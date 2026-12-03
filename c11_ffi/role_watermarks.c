/* Execute each endpoint call of the same fixture on a canary-filled stack.
 * The C harness and the caller-owned buffers live on the process stack/data. */
#include "pq_slipstream.h"
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern void pqs_stack_call(void *top, void (*callback)(void));

enum Role { CLIENT_ROLE, SERVER_ROLE, GUARD_ROLE };
enum Kind { INIT, EXCHANGE, REJECTED };
enum Operation { INIT_CLIENT, INIT_SERVER, INIT_GUARD, CHALLENGE, ADMIT, CLIENT_STEP, SERVER_STEP };
static struct {
    enum Operation operation;
    void *context;
    const pqs_guard *guard;
    const uint8_t *peer, *key, *input;
    uint8_t *output;
    uint32_t op, arg;
    size_t length;
    int32_t result;
} call;

_Alignas(16) static uint8_t stack_water[65536];
static size_t peaks[3][3];
static void invoke(void) {
    switch (call.operation) {
    case INIT_CLIENT: call.result = pqs_client_init(call.context, call.length, call.input); break;
    case INIT_SERVER: call.result = pqs_server_init(call.context); break;
    case INIT_GUARD: call.result = pqs_guard_init(call.context, call.key); break;
    case CHALLENGE: call.result = pqs_challenge(call.context, call.peer, call.arg,
        call.input, call.length, call.output); break;
    case ADMIT: call.result = pqs_admit(call.context, call.guard, call.peer, call.arg,
        call.key, call.input, call.length, call.output); break;
    case CLIENT_STEP: call.result = pqs_client_step(call.context, call.op, call.arg,
        call.key, call.input, call.length, call.output); break;
    case SERVER_STEP: call.result = pqs_server_step(call.context, call.op, call.arg,
        call.key, call.input, call.length, call.output); break;
    }
}
static int32_t observed(enum Role role, enum Operation op) {
    call.operation = op;
    memset(stack_water, 0x7b, sizeof stack_water);
    pqs_stack_call(stack_water + sizeof stack_water, invoke);
    size_t i = 0;
    while (i < sizeof stack_water && stack_water[i] == 0x7b) ++i;
    size_t used = sizeof stack_water - i;
    enum Kind kind = call.result < 0 ? REJECTED : op <= INIT_GUARD ? INIT : EXCHANGE;
    if (used > peaks[role][kind]) peaks[role][kind] = used;
    return call.result;
}
static int32_t client_init(pqs_client *c, size_t mtu, const uint8_t *nonce) {
    call.context = c; call.input = nonce; call.length = mtu;
    return observed(CLIENT_ROLE, INIT_CLIENT);
}
static int32_t server_init(pqs_server *s) {
    call.context = s;
    return observed(SERVER_ROLE, INIT_SERVER);
}
static int32_t guard_init(pqs_guard *g, const uint8_t *key) {
    call.context = g; call.key = key;
    return observed(GUARD_ROLE, INIT_GUARD);
}
static int32_t challenge(pqs_guard *g, const uint8_t *p, uint32_t tick,
                         const uint8_t *input, size_t n, uint8_t *out) {
    call.context = g; call.peer = p; call.arg = tick; call.input = input;
    call.length = n; call.output = out;
    return observed(GUARD_ROLE, CHALLENGE);
}
static int32_t admit(pqs_server *s, const pqs_guard *g, const uint8_t *p, uint32_t tick,
                     const uint8_t *key, const uint8_t *input, size_t n, uint8_t *out) {
    call.context = s; call.guard = g; call.peer = p; call.arg = tick; call.key = key;
    call.input = input; call.length = n; call.output = out;
    return observed(SERVER_ROLE, ADMIT);
}
static int32_t step(enum Role role, void *handle, uint32_t op, uint32_t arg,
                    const uint8_t *key, const uint8_t *input, size_t n, uint8_t *out) {
    call.context = handle; call.op = op; call.arg = arg; call.key = key;
    call.input = input; call.length = n; call.output = out;
    return observed(role, role == CLIENT_ROLE ? CLIENT_STEP : SERVER_STEP);
}

#define pqs_client_init client_init
#define pqs_server_init_ranked server_init
#define pqs_guard_init guard_init
#define pqs_challenge challenge
#define pqs_admit admit
#define pqs_client_step(handle, ...) step(CLIENT_ROLE, handle, __VA_ARGS__)
#define pqs_server_step(handle, ...) step(SERVER_ROLE, handle, __VA_ARGS__)
#define pqs_consumer_run observed_consumer
#define pqs_consumer_result observed_result
#define app_main observed_main
#define PQS_EXTRA_REJECTIONS 1
#include "esp32c3/consumer.c"

void pqs_role_watermarks(size_t mtu) {
    memset(peaks, 0, sizeof peaks);
    if (observed_consumer(mtu)) abort();
    const char *const names[] = {"client", "server", "guard"};
    for (unsigned i = 0; i < 3; ++i) {
        assert(peaks[i][0] && peaks[i][1] && peaks[i][2]);
        printf("MTU %zu %s stack watermark init=%zu exchange=%zu rejected=%zu bytes\n",
               mtu, names[i], peaks[i][0], peaks[i][1], peaks[i][2]);
    }
}
