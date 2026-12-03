#ifndef PQ_SLIPSTREAM_H
#define PQ_SLIPSTREAM_H
#include <stddef.h>
#include <stdint.h>

/* Non-copyable, caller-owned storage. Initialize before use. All pointers must
 * be non-null even for empty input. Within a call buffers and contexts must be
 * disjoint and appropriately aligned. Serialize access to each context.
 * Do not snapshot, fork or restore active sessions. Call the matching retire function before reuse or release. */
typedef struct { _Alignas(16) unsigned char opaque[48]; } pqs_guard;
typedef struct { _Alignas(16) unsigned char opaque[4096]; } pqs_client;
typedef struct { _Alignas(16) unsigned char opaque[2304]; } pqs_server;
enum pqs_op {
 PQS_HELLO, PQS_OPEN, PQS_READY, PQS_OFFER, PQS_CHECK_OFFER_ACK, PQS_ACCEPT_REPLY,
 PQS_REPLY_ACK, PQS_FINISH, PQS_DONE, PQS_ACCEPT_OFFER, PQS_OFFER_ACK, PQS_REPLY,
 PQS_CHECK_REPLY_ACK, PQS_ACCEPT_FINISH, PQS_OCCUPIED, PQS_PEER,
 PQS_CHECK_OFFER_RANK, PQS_REPLY_RANK, PQS_OFFER_RANK, PQS_CHECK_REPLY_RANK,
 PQS_SEAL=20, PQS_UNSEAL, PQS_RATCHET, PQS_RECEIPT, PQS_CHECK_RECEIPT, PQS_OPEN_BOUNDED,
 PQS_TURN, PQS_ACCEPT_TURN_ACK, PQS_ACCEPT_TURN
};
enum pqs_err {PQS_FORMAT=-1,PQS_AUTH=-2,PQS_PUZZLE=-3,PQS_BUSY=-4,PQS_PHASE=-5,
              PQS_REPLAY=-6,PQS_EPOCH=-7,PQS_CAPACITY=-8,PQS_CRYPTO=-9};
size_t pqs_size(uint32_t which); /* Actual guard/client/server Rust sizes, selectors 0/1/2 */
int32_t pqs_guard_init(pqs_guard *,const uint8_t key[32]);
int32_t pqs_client_init(pqs_client *,size_t mtu,const uint8_t fresh_nonce[16]);
int32_t pqs_server_init(pqs_server *);
int32_t pqs_client_init_legacy(pqs_client *,size_t mtu,const uint8_t fresh_nonce[16]);
int32_t pqs_server_init_legacy(pqs_server *);
int32_t pqs_server_init_ranked(pqs_server *); /* Require authenticated TURN before REPLY. */
/* Retire once and reinitialize before using the handle again. */
void pqs_client_retire(pqs_client *);
void pqs_server_retire(pqs_server *);
void pqs_guard_retire(pqs_guard *);
int32_t pqs_challenge(pqs_guard *,const uint8_t peer[16],uint32_t tick,
                      const uint8_t *hello,size_t n,uint8_t out[256]);
int32_t pqs_admit(pqs_server *,const pqs_guard *,const uint8_t peer[16],uint32_t tick,
                  const uint8_t device_psk[32],const uint8_t *open,size_t n,uint8_t out[256]);
/* OPEN uses seed[0..32] = device PSK and arg = work counter. READY uses
 * scalar,d,z. ACCEPT_OFFER uses scalar,m. Use fresh independent CSPRNG draws
 * for each exchange. For other ops pass a zero-filled 96-byte array.
 * OPEN_BOUNDED tries at most 64 counters once per client context.
 * OFFER/REPLY arg selects the index (32..95 = GF(2) repair, 255 = XOR parity).
 * Rank feedback encodes the nonpivot bitmap. Authenticate a zero complement
 * before switching flights. Retry FINISH until an authenticated DONE arrives.
 * Frame operations return
 * output length. ACCEPT_OFFER/ACCEPT_REPLY return 0 incomplete or 1 complete.
 * CHECK_*_ACK returns a four-byte big-endian bitmap. On any negative code
 * discard output. Retransmit stored OPEN and cache immutable flight material.
 * tick is a trusted monotone cookie bucket. Rotate cookie key on reboot.
 * Direct every post-admission response to PQS_PEER (16 bytes).
 * peer is a trusted 16-byte transport endpoint identifier (including port). */
int32_t pqs_client_step(pqs_client *,uint32_t op,uint32_t arg,const uint8_t seed[96],
                        const uint8_t *input,size_t n,uint8_t out[256]);
int32_t pqs_server_step(pqs_server *,uint32_t op,uint32_t arg,const uint8_t seed[96],
                        const uint8_t *input,size_t n,uint8_t out[256]);
#endif
