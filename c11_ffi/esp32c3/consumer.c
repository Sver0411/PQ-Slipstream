#include "pq_slipstream.h"
#ifdef PQS_FREESTANDING
int memcmp(const void *a, const void *b, size_t n);
#else
#include <string.h>
#endif

/* Only deterministic fixtures. This application has no radio or entropy input. */
static pqs_guard guard;
static pqs_client client;
static pqs_server server;
static uint8_t a[256], b[256], transcript[256];
static uint8_t cseed[96], sseed[96], psk[96], peer[16], cookie[32];
volatile int pqs_consumer_result;
#define CHECK(x) do { if (!(x)) return __LINE__; } while (0)
#define CLIENT(op,arg,key,src,n,dst) pqs_client_step(&client,op,arg,key,src,n,dst)
#define SERVER(op,arg,src,n,dst) pqs_server_step(&server,op,arg,sseed,src,n,dst)

static int exchange(size_t mtu) {
    CHECK(pqs_client_init(&client, mtu, peer) == 0);
    CHECK(pqs_server_init_ranked(&server) == 0);
    CHECK(pqs_guard_init(&guard, cookie) == 0);
    CHECK(CLIENT(PQS_HELLO, 0, cseed, b, 0, a) == 64);
#ifdef PQS_EXTRA_REJECTIONS
    a[63] = 1;
    CHECK(pqs_challenge(&guard, peer, 1, a, 64, b) == PQS_FORMAT);
    a[63] = 0;
#endif
    CHECK(pqs_challenge(&guard, peer, 1, a, 64, b) == 41);
    CHECK(CLIENT(PQS_OPEN_BOUNDED, 0, psk, b, 41, a) == 61);
#ifdef PQS_EXTRA_REJECTIONS
    a[60] ^= 1;
    CHECK(pqs_admit(&server, &guard, peer, 1, psk, a, 61, b) == PQS_AUTH);
    a[60] ^= 1;
#endif
    CHECK(pqs_admit(&server, &guard, peer, 1, psk, a, 61, b) == 36);
    CHECK(CLIENT(PQS_READY, 0, cseed, b, 36, a) == 0);
    for (unsigned reply = 0; reply < 2; reply++) {
        size_t width = mtu - 37, len = reply ? 816 : 832;
        unsigned count = (unsigned)((len + width - 1) / width);
        int complete = 0;
        for (unsigned i = 2; i < 96 && !complete; i++) {
            if (i == count) i = 32;
            int n = reply ? SERVER(PQS_REPLY, i, b, 0, a) : CLIENT(PQS_OFFER, i, cseed, b, 0, a);
            CHECK(n > 0 && (size_t)n <= mtu);
            complete = reply ? CLIENT(PQS_ACCEPT_REPLY, 0, cseed, a, (size_t)n, b)
                             : SERVER(PQS_ACCEPT_OFFER, 0, a, (size_t)n, b);
            CHECK(complete == 0 || complete == 1);
        }
        CHECK(complete == 1);
        int n = reply ? CLIENT(PQS_REPLY_RANK, 0, cseed, b, 0, a) : SERVER(PQS_OFFER_RANK, 0, b, 0, a);
        CHECK(n == 36);
        CHECK((reply ? SERVER(PQS_CHECK_REPLY_RANK, 0, a, (size_t)n, b)
                     : CLIENT(PQS_CHECK_OFFER_RANK, 0, cseed, a, (size_t)n, b)) == 4);
        CHECK(b[0] == 0 && b[1] == 0 && b[2] == 0 && b[3] == 0);
        if (!reply) {
            CHECK(SERVER(PQS_REPLY, 0, b, 0, transcript) == PQS_PHASE);
            CHECK(CLIENT(PQS_TURN, 0, cseed, a, 36, transcript) == 36);
            CHECK(SERVER(PQS_ACCEPT_TURN, 0, transcript, 36, b) == 36);
            int frame_length = SERVER(PQS_REPLY, 0, a, 0, transcript);
            CHECK(frame_length > 0);
            CHECK(CLIENT(PQS_ACCEPT_REPLY, 0, cseed, transcript, (size_t)frame_length, a) == PQS_PHASE);
            CHECK(CLIENT(PQS_ACCEPT_TURN_ACK, 0, cseed, b, 36, a) == 0);
        }
    }
    CHECK(CLIENT(PQS_FINISH, 0, cseed, b, 0, a) == 36);
    CHECK(SERVER(PQS_ACCEPT_FINISH, 0, a, 36, b) == 36);
    CHECK(CLIENT(PQS_DONE, 0, cseed, b, 36, a) == 0);
    CHECK(CLIENT(PQS_SEAL, 0, cseed, psk, 17, a) == 46);
    CHECK(SERVER(PQS_UNSEAL, 0, a, 46, b) == 17);
    CHECK(memcmp(b, psk, 17) == 0);
    pqs_client_retire(&client);
    pqs_server_retire(&server);
    pqs_guard_retire(&guard);
    return 0;
}

int pqs_consumer_run(size_t mtu) {
    for (size_t i = 0; i < 96; i++) {
        cseed[i] = (uint8_t)(i + 1);
        sseed[i] = (uint8_t)(3 * i + 1);
        psk[i] = (uint8_t)(7 * i + 13);
    }
    peer[0] = (uint8_t)(mtu / 64);
    return exchange(mtu);
}

void app_main(void) {
    for (size_t mtu = 64; mtu <= 256; mtu *= 2) {
        pqs_consumer_result = pqs_consumer_run(mtu);
        if (pqs_consumer_result) return;
    }
}

#ifdef PQS_TEST_HOST
int main(void) {
    app_main();
    return pqs_consumer_result != 0;
}
#endif
