#include "pq_slipstream.h"
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

static pqs_client client;
static pqs_server server;
static pqs_guard guard;
static uint8_t a[256], b[256], cseed[96], sseed[96], psk[96], peer[16], cookie_key[32];
static unsigned mtu, failing_line;
_Alignas(16) static unsigned char measured_stack[65536];
extern void pqs_stack_call(void *top, void (*callback)(void));
#ifndef PQS_STACK_BUDGET
#define PQS_STACK_BUDGET 8192
#endif
#define CHECK(x) do { if (!(x)) { failing_line=__LINE__; return; } } while (0)
#define CLIENT(op,arg,key,src,n,dst) pqs_client_step(&client,op,arg,key,src,n,dst)
#define SERVER(op,arg,src,n,dst) pqs_server_step(&server,op,arg,sseed,src,n,dst)
static void exchange(void) {
    CHECK(!pqs_guard_init(&guard,cookie_key));
    CHECK(!pqs_client_init_legacy(&client,mtu,peer));
    CHECK(!pqs_server_init_legacy(&server));
    CHECK(CLIENT(PQS_HELLO,0,cseed,b,0,a)==64);
    CHECK(pqs_challenge(&guard,peer,7,a,64,b)==41);
    CHECK(CLIENT(PQS_OPEN,0,psk,b,41,a)==61);
    a[60]^=1;
    CHECK(pqs_admit(&server,&guard,peer,7,psk,a,61,b)==PQS_AUTH);
    CHECK(SERVER(PQS_OCCUPIED,0,a,0,b)==0);
    a[60]^=1;
    CHECK(pqs_admit(&server,&guard,peer,7,psk,a,61,b)==36);
    CHECK(CLIENT(PQS_READY,0,cseed,b,36,a)==0);
    CHECK(SERVER(PQS_PEER,0,a,0,b)==16 && !memcmp(peer,b,16));
    for (unsigned flight=0;flight<2;flight++) {
        unsigned cap=mtu-37, count=((flight?816:832)+cap-1)/cap;
        for(unsigned j=1;j<=count;j++){
            unsigned idx=j==count?255:j;
            int n=flight?SERVER(PQS_REPLY,idx,b,0,a):CLIENT(PQS_OFFER,idx,cseed,b,0,a);
            CHECK(n>0 && (unsigned)n<=mtu);
            CHECK((flight?CLIENT(PQS_ACCEPT_REPLY,0,cseed,a,(size_t)n,b):SERVER(PQS_ACCEPT_OFFER,0,a,(size_t)n,b))==(j==count));
        }
        CHECK((flight?CLIENT(PQS_REPLY_ACK,0,cseed,a,0,b):SERVER(PQS_OFFER_ACK,0,a,0,b))==40);
        CHECK((flight?SERVER(PQS_CHECK_REPLY_ACK,0,b,40,a):CLIENT(PQS_CHECK_OFFER_ACK,0,cseed,b,40,a))==4);
    }
    CHECK(CLIENT(PQS_FINISH,0,cseed,b,0,a)==36);
    CHECK(SERVER(PQS_ACCEPT_FINISH,0,a,36,b)==36);
    CHECK(CLIENT(PQS_DONE,0,cseed,b,36,a)==0);
    CHECK(CLIENT(PQS_RATCHET,0,cseed,b,0,a)==0);
    CHECK(CLIENT(PQS_RATCHET,0,cseed,b,0,a)==PQS_EPOCH);
    CHECK(CLIENT(PQS_SEAL,0,cseed,psk,17,a)==46);
    CHECK(SERVER(PQS_UNSEAL,0,a,46,b)==17 && !memcmp(b,psk,17));
    CHECK(SERVER(PQS_UNSEAL,0,a,46,b)==PQS_REPLAY);
    CHECK(SERVER(PQS_RECEIPT,0,a,0,b)==21);
    CHECK(CLIENT(PQS_CHECK_RECEIPT,0,cseed,b,21,a)==0);
}
extern int pqs_consumer_run(size_t mtu);
extern void pqs_check_refinement(size_t mtu);
extern void pqs_role_watermarks(size_t mtu);
extern uint64_t count_allocations_start(void);
extern uint64_t count_allocations_stop(void);
static void coded_exchange(void) { failing_line = (unsigned)pqs_consumer_run(mtu); }
static void empty(void) { }
static size_t measure(void (*run)(void),uint8_t pattern){
    memset(measured_stack,pattern,sizeof measured_stack);
    pqs_stack_call(measured_stack+sizeof measured_stack,run);
    size_t i=0;
    while(i<sizeof measured_stack && measured_stack[i]==pattern) i++;
    return sizeof measured_stack-i;
}
int main(void){
    printf("resident Rust bytes guard=%zu client=%zu server=%zu\n",pqs_size(0),pqs_size(1),pqs_size(2));
    printf("C storage bytes guard=%zu client=%zu server=%zu\n",sizeof guard,sizeof client,sizeof server);
    printf("empty callback stack watermark=%zu bytes\n",measure(empty,0x5a));
    // Warm dynamic bindings on the process stack before testing steady-state calls.
    mtu=64; exchange();
    size_t peak=0;
    for(mtu=64;mtu<=256;mtu*=2) {
        size_t max=0;
        for(unsigned seed=0;seed<16;seed++){
            for(unsigned i=0;i<96;i++){
                cseed[i]=(uint8_t)(i+seed); sseed[i]=(uint8_t)(3*i+seed+1);psk[i]=(uint8_t)(7*i+13);
            }
            peer[0]=(uint8_t)(seed+1);
            size_t used=measure(exchange,(uint8_t)(0x59+seed));
            if(failing_line){fprintf(stderr,"C harness failed at line %u\n",failing_line);return 1;}
            if(used>max)max=used;
        }
        printf("MTU %u complete C handshake stack watermark=%zu bytes\n",mtu,max);
        if(max>peak)peak=max;
    }
    for(mtu=64;mtu<=256;mtu*=2) {
        size_t max=0;
        for(unsigned i=0;i<8;i++) {
            size_t used=measure(coded_exchange,(uint8_t)(0x76+i));
            if(failing_line){fprintf(stderr,"C coded harness failed at line %u\n",failing_line);return 1;}
            if(used>max)max=used;
        }
        printf("MTU %u coded C handshake stack watermark=%zu bytes\n",mtu,max);
        if(max>peak)peak=max;
    }
    count_allocations_start();
    void *volatile positive = malloc(37);
    if (!positive) return 1;
    free(positive);
    if (!count_allocations_stop()) return 1;

    count_allocations_start();
    for (mtu=64;mtu<=256;mtu*=2) {
        if (pqs_consumer_run(mtu)) return 1;
        pqs_check_refinement(mtu);
    }
    if (count_allocations_stop() != 0) return 1;
    puts("ranked C11 allocation gate: 0 allocations, positive control detected");
    puts("ranked C11 endpoint refinement passed at 64, 128 and 256 B");
    for (mtu=64;mtu<=256;mtu*=2) pqs_role_watermarks(mtu);
    return peak >= PQS_STACK_BUDGET || peak == 0;
}
