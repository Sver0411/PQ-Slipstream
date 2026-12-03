/* Ordering and stutter checks against the compiled ranked C11 entry points. */
#include "pq_slipstream.h"
#include <assert.h>
#include <string.h>

static pqs_client client, shadow;
static pqs_server server;
static pqs_guard guard;
static uint8_t tmp[256], ready[256], offer_complete[256], turn[256], ack[256], reply[256], previous[256];
static uint8_t cookie[32] = {1}, seeds[96] = {2, [32] = 3, [64] = 4};
static uint8_t psk[96] = {5}, peer[16] = {6};

#define C(who,op,arg,key,p,len,out) pqs_client_step(who,op,arg,key,p,len,out)
#define S(op,arg,p,len,out) pqs_server_step(&server,op,arg,seeds,p,len,out)

static void admit(pqs_client *endpoint, size_t mtu, unsigned tick) {
    assert(!pqs_client_init(endpoint, mtu, peer));
    assert(C(endpoint, PQS_HELLO, 0, seeds, tmp, 0, ready) == 64);
    assert(pqs_challenge(&guard, peer, tick, ready, 64, tmp) == 41);
    assert(C(endpoint, PQS_OPEN_BOUNDED, 0, psk, tmp, 40, ready) == PQS_FORMAT);
    tmp[24] = 4;
    assert(C(endpoint, PQS_OPEN_BOUNDED, 0, psk, tmp, 41, ready) == PQS_FORMAT);
    tmp[24] = 0;
    assert(C(endpoint, PQS_OPEN_BOUNDED, 0, psk, tmp, 41, ready) == 61);
    assert(pqs_admit(&server, &guard, peer, tick, psk, ready, 61, tmp) == 36);
    assert(!C(endpoint, PQS_READY, 0, seeds, tmp, 36, ready));
}

static void decode_offer(size_t mtu) {
    unsigned count = (832 + (unsigned)mtu - 38) / ((unsigned)mtu - 37);
    assert(S(PQS_OFFER_RANK, 0, tmp, 0, offer_complete) == 40);
    assert(C(&client, PQS_TURN, 0, seeds, offer_complete, 40, tmp) == PQS_PHASE);
    for (unsigned i = 0; i < count; ++i) {
        int n = C(&client, PQS_OFFER, i, seeds, ready, 0, tmp);
        assert(n > 0 && S(PQS_ACCEPT_OFFER, 0, tmp, (size_t)n, ready) == (i + 1 == count));
    }
    assert(S(PQS_REPLY, 0, tmp, 0, ready) == PQS_PHASE);
    assert(S(PQS_ACCEPT_FINISH, 0, tmp, 36, ready) == PQS_PHASE);
    assert(S(PQS_OFFER_RANK, 0, tmp, 0, offer_complete) == 36);
}

void pqs_check_refinement(size_t mtu) {
    assert(!pqs_guard_init(&guard, cookie));
    assert(!pqs_server_init(&server));
    admit(&client, mtu, 1);
    decode_offer(mtu);
    assert(C(&client, PQS_TURN, 0, seeds, offer_complete, 36, turn) == 36);
    assert(S(PQS_ACCEPT_TURN, 0, turn, 36, previous) == 36);

    assert(!pqs_server_init(&server));
    admit(&client, mtu, 2);
    admit(&shadow, mtu, 2);
    decode_offer(mtu);
    assert(C(&shadow, PQS_TURN, 0, seeds, offer_complete, 36, turn) == 36);
    assert(S(PQS_ACCEPT_TURN, 0, turn, 36, ack) == 36);
    int n = S(PQS_REPLY, 0, tmp, 0, reply);
    assert(n > 0);
    assert(C(&client, PQS_ACCEPT_REPLY, 0, seeds, reply, (size_t)n, tmp) == PQS_PHASE);
    assert(C(&client, PQS_ACCEPT_TURN_ACK, 0, seeds, ack, 36, tmp) == PQS_PHASE);
    assert(C(&client, PQS_REPLY_RANK, 0, seeds, tmp, 0, ready) == PQS_PHASE);
    assert(C(&client, PQS_TURN, 0, seeds, offer_complete, 36, tmp) == 36);
    assert(!memcmp(tmp, turn, 36));
    assert(C(&client, PQS_ACCEPT_TURN_ACK, 0, seeds, previous, 36, tmp) == PQS_AUTH);
    assert(C(&client, PQS_ACCEPT_REPLY, 0, seeds, reply, (size_t)n, tmp) == PQS_PHASE);
    assert(!C(&client, PQS_ACCEPT_TURN_ACK, 0, seeds, ack, 36, tmp));
    assert(!C(&client, PQS_ACCEPT_TURN_ACK, 0, seeds, ack, 36, tmp));
    assert(C(&client, PQS_TURN, 0, seeds, offer_complete, 36, tmp) == 36);
    assert(!memcmp(tmp, turn, 36));
    assert(S(PQS_ACCEPT_TURN, 0, turn, 36, tmp) == 36);
    assert(!memcmp(tmp, ack, 36));

    unsigned count = (816 + (unsigned)mtu - 38) / ((unsigned)mtu - 37);
    for (unsigned i = 0; i < count; ++i) {
        n = S(PQS_REPLY, i, tmp, 0, reply);
        assert(n > 0);
        assert(C(&client, PQS_ACCEPT_REPLY, 0, seeds, reply, (size_t)n, tmp) == (i + 1 == count));
    }
    assert(C(&client, PQS_FINISH, 0, seeds, tmp, 0, turn) == 36);
    assert(S(PQS_ACCEPT_FINISH, 0, turn, 36, tmp) == 36);
    assert(S(PQS_ACCEPT_FINISH, 0, turn, 36, ready) == 36);
    assert(!memcmp(tmp, ready, 36));
    assert(!C(&client, PQS_DONE, 0, seeds, ready, 36, tmp));
}
