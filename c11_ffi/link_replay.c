/* Independent C11 scheduler over the ranked ABI and the shared slot tapes. */
#include "pq_slipstream.h"
#include <assert.h>
#include <inttypes.h>
#include <stdio.h>
#include <string.h>

enum Policy { RETAINED, XOR, FIXED, RATELESS };
enum Class { DATA, RANK, COMPLETE, CONTROL, DONE };
typedef struct {
    char tape[2][257];
    unsigned mtu, slot, sent[2], bytes, repairs, attempts[4], start, blackout;
    int all_feedback, no_done;
    uint64_t hash;
} Link;

static pqs_guard guard;
static pqs_client client;
static pqs_server server;
static uint8_t cseed[96], sseed[96], psk[96], peer[16], nonce[16], cookie[32];
static uint8_t frame[256], feedback[256], control[256], scratch[256];
#define CLIENT(op,arg,key,in,n,out) pqs_client_step(&client,op,arg,key,in,n,out)
#define SERVER(op,arg,in,n,out) pqs_server_step(&server,op,arg,sseed,in,n,out)

static void digest(Link *link, unsigned byte) {
    link->hash = (link->hash ^ byte) * UINT64_C(0x100000001b3);
}
static void idle(Link *link) {
    if (link->slot < 256) link->slot++;
}
static int sent(Link *link, unsigned dir, const uint8_t *p, int count, enum Class kind) {
    if (link->slot == 256) return 0;
    assert(count > 0 && (unsigned)count <= link->mtu);
    for (int shift = 24; shift >= 0; shift -= 8)
        digest(link, (link->slot >> shift) & 255);
    digest(link, dir);
    digest(link, (unsigned)count >> 8);
    digest(link, (unsigned)count & 255);
    for (int i = 0; i < count; ++i) digest(link, p[i]);
    int deliver = link->tape[dir][link->slot] == '1';
    if ((kind == RANK || (kind == COMPLETE && link->all_feedback)) &&
        link->slot - link->start < link->blackout) deliver = 0;
    if (kind == DONE && link->no_done) deliver = 0;
    link->sent[dir]++;
    link->bytes += (unsigned)count;
    idle(link);
    return deliver;
}

static unsigned burst(enum Policy policy, unsigned count, unsigned *systematic,
                      unsigned *repair, unsigned *cursor, uint32_t pending,
                      int heard, unsigned out[8]) {
    unsigned n = 0;
    while (*systematic < count && n < 8) out[n++] = (*systematic)++;
    if (n) return n;
    unsigned limit = policy == XOR ? 1 : policy == FIXED ? 4 :
                     policy == RATELESS && !heard ? 64 : 0;
    while (*repair < limit && n < 8) {
        out[n++] = policy == XOR ? 255 : 32 + *repair;
        (*repair)++;
    }
    if (n) return n;
    uint32_t emitted = 0;
    for (unsigned j = 0; j < count; j++) {
        unsigned i = *cursor;
        *cursor = (i + 1) % count;
        if (pending & (UINT32_C(1) << i)) {
            emitted |= UINT32_C(1) << i;
            out[n++] = i;
            if (n == 8 || emitted == pending) break;
        }
    }
    if (!n) out[n++] = 0;
    return n;
}

static int flight(Link *link, enum Policy policy, unsigned reply) {
    unsigned width = link->mtu - 37;
    unsigned count = ((reply ? 816 : 832) + width - 1) / width;
    unsigned systematic = 0, repair = 0, cursor = 0, indices[8];
    uint32_t pending = (UINT32_C(1) << count) - 1;
    int heard = 0;
    link->start = link->slot;
    while (link->slot < 256) {
        unsigned n = burst(policy, count, &systematic, &repair, &cursor, pending, heard, indices);
        int delivered = 0;
        heard = 0;
        for (unsigned j = 0; j < n; ++j) {
            if (link->slot == 256) return 0;
            unsigned i = indices[j];
            link->repairs += i >= count;
            int len = reply ? SERVER(PQS_REPLY, i, scratch, 0, frame) :
                              CLIENT(PQS_OFFER, i, cseed, scratch, 0, frame);
            if (sent(link, reply, frame, len, DATA)) {
                delivered = 1;
                int result = reply ? CLIENT(PQS_ACCEPT_REPLY, 0, cseed, frame, (size_t)len, scratch) :
                                     SERVER(PQS_ACCEPT_OFFER, 0, frame, (size_t)len, scratch);
                assert(result == 0 || result == 1);
            }
        }
        if (!delivered) {
            idle(link);
            continue;
        }
        int m = reply ? CLIENT(PQS_REPLY_RANK, 0, cseed, scratch, 0, feedback) :
                        SERVER(PQS_OFFER_RANK, 0, scratch, 0, feedback);
        if (sent(link, 1 - reply, feedback, m, m == 36 ? COMPLETE : RANK)) {
            int status = reply ? SERVER(PQS_CHECK_REPLY_RANK, 0, feedback, (size_t)m, scratch) :
                CLIENT(PQS_CHECK_OFFER_RANK, 0, cseed, feedback, (size_t)m, scratch);
            assert(status == 4);
            uint32_t missing = 0;
            for (unsigned k = 0; k < 4; ++k) missing = (missing << 8) | scratch[k];
            if (!missing) return 1;
            pending &= missing;
            heard = 1;
        }
    }
    return 0;
}

static const char *exchange(Link *link, enum Policy policy) {
    assert(!pqs_guard_init(&guard, cookie));
    assert(!pqs_client_init(&client, link->mtu, nonce));
    assert(!pqs_server_init(&server));
    int hello = CLIENT(PQS_HELLO, 0, cseed, scratch, 0, control);
    int open = 0;
    for (unsigned i = 0; i < 8 && link->slot < 256; ++i) {
        link->attempts[0]++;
        if (sent(link, 0, control, hello, CONTROL)) {
            int retry = pqs_challenge(&guard, peer, 1, control, (size_t)hello, frame);
            if (sent(link, 1, frame, retry, CONTROL)) {
                open = CLIENT(PQS_OPEN_BOUNDED, 0, psk, frame, (size_t)retry, control);
                assert(open == 61);
                break;
            }
        } else idle(link);
    }
    if (!open) return "hello";
    int admitted = 0;
    for (unsigned i = 0; i < 8 && link->slot < 256; ++i) {
        link->attempts[1]++;
        if (sent(link, 0, control, open, CONTROL)) {
            int ready = pqs_admit(&server, &guard, peer, 1, psk, control, (size_t)open, frame);
            if (sent(link, 1, frame, ready, CONTROL)) {
                assert(!CLIENT(PQS_READY, 0, cseed, frame, (size_t)ready, scratch));
                admitted = 1;
                break;
            }
        } else idle(link);
    }
    if (!admitted) return "open";
    if (!flight(link, policy, 0)) return "offer_rank";
    int turn = CLIENT(PQS_TURN, 0, cseed, feedback, 36, control);
    int turned = 0;
    for (unsigned i = 0; i < 8 && link->slot < 256; ++i) {
        link->attempts[2]++;
        if (sent(link, 0, control, turn, CONTROL)) {
            int ack = SERVER(PQS_ACCEPT_TURN, 0, control, (size_t)turn, frame);
            if (sent(link, 1, frame, ack, CONTROL)) {
                assert(!CLIENT(PQS_ACCEPT_TURN_ACK, 0, cseed, frame, (size_t)ack, scratch));
                turned = 1;
                break;
            }
        } else idle(link);
    }
    if (!turned) return "turn";
    if (!flight(link, policy, 1)) return "reply_rank";
    int finish = CLIENT(PQS_FINISH, 0, cseed, scratch, 0, control);
    for (unsigned i = 0; i < 8 && link->slot < 256; ++i) {
        link->attempts[3]++;
        if (sent(link, 0, control, finish, CONTROL)) {
            int done = SERVER(PQS_ACCEPT_FINISH, 0, control, (size_t)finish, frame);
            if (sent(link, 1, frame, done, DONE)) {
                assert(!CLIENT(PQS_DONE, 0, cseed, frame, (size_t)done, scratch));
                return "complete";
            }
        } else idle(link);
    }
    return "finish";
}

static void hex_decode(uint8_t *out, size_t n, const char *hex) {
    static const char digits[] = "0123456789abcdef";
    for (size_t i = 0; i < n; ++i) {
        const char *high = strchr(digits, hex[2 * i]), *low = strchr(digits, hex[2 * i + 1]);
        assert(high && low && *high && *low);
        out[i] = (uint8_t)((high - digits) * 16 + (low - digits));
    }
}
int main(void) {
    memset(peer, 19, sizeof peer);
    memset(cookie, 20, sizeof cookie);
    memset(psk, 50, sizeof psk);
    for (;;) {
        Link link = {.hash = UINT64_C(0xcbf29ce484222325)};
        uint64_t seed;
        unsigned arm;
        char keys[321];
        int n = scanf("%u %" SCNu64 " %u %u %d %d %256s %256s %320s", &link.mtu,
                      &seed, &arm, &link.blackout, &link.all_feedback, &link.no_done,
                      link.tape[0], link.tape[1], keys);
        if (n == EOF) return 0;
        assert(n == 9 && arm <= RATELESS);
        for (unsigned j = 0; j < 8; ++j) nonce[7 - j] = (uint8_t)(seed >> (8 * j));
        hex_decode(cseed, 96, keys);
        hex_decode(sseed, 64, keys + 192);
        const char *stage = exchange(&link, (enum Policy)arm);
        printf("%s,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%016" PRIx64 "\n", stage,
            link.slot, link.sent[0], link.sent[1], link.bytes, link.repairs,
            link.attempts[0], link.attempts[1], link.attempts[2], link.attempts[3],
            link.slot - link.sent[0] - link.sent[1], link.hash);
    }
}
