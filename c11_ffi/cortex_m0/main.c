/* Freestanding STM32F072RB C11 firmware with a debugger-readable result. */
#include "pq_slipstream.h"

extern void app_main(void);
extern volatile int pqs_consumer_result;
extern uint32_t __stack_base[], __stack_top[];
volatile uint32_t result[4];

void firmware(void) {
    app_main();
    const volatile uint32_t *water = __stack_base;
    while ((uintptr_t)water < (uintptr_t)__stack_top && *water == UINT32_C(0xa5a5a5a5)) water++;
    result[0] = (uint32_t)pqs_consumer_result;
    result[1] = (uint32_t)((uintptr_t)__stack_top - (uintptr_t)water);
    result[2] = (uint32_t)((uintptr_t)__stack_top - (uintptr_t)__stack_base);
    result[3] = UINT32_C(0x50515332);
    for (;;) __asm__ volatile ("wfi");
}

void *memcpy(void *dst, const void *src, size_t n) {
  uint8_t *d = dst;
  const uint8_t *s = src;
  for (size_t i = 0; i < n; i++) d[i] = s[i];
  return dst;
}
void *memmove(void *dst, const void *src, size_t n) {
  uint8_t *d = dst;
  const uint8_t *s = src;
  if ((uintptr_t)d <= (uintptr_t)s) return memcpy(dst, src, n);
  while (n) { n--; d[n] = s[n]; }
  return dst;
}
void *memset(void *dst, int value, size_t n) {
  uint8_t *d = dst;
  for (size_t i = 0; i < n; i++) d[i] = (uint8_t)value;
  return dst;
}
int memcmp(const void *a, const void *b, size_t n) {
  const uint8_t *left = a, *right = b;
  for (size_t i = 0; i < n; i++)
    if (left[i] != right[i]) return (int)left[i] - (int)right[i];
  return 0;
}
void __aeabi_memcpy(void *dst, const void *src, size_t n) { memcpy(dst, src, n); }
void __aeabi_memcpy4(void *dst, const void *src, size_t n) { memcpy(dst, src, n); }
void __aeabi_memcpy8(void *dst, const void *src, size_t n) { memcpy(dst, src, n); }
void __aeabi_memclr(void *dst, size_t n) { memset(dst, 0, n); }
void __aeabi_memclr4(void *dst, size_t n) { memset(dst, 0, n); }
void __aeabi_memclr8(void *dst, size_t n) { memset(dst, 0, n); }
void __aeabi_memset(void *dst, size_t n, int v) { memset(dst, v, n); }
void __aeabi_memset4(void *dst, size_t n, int v) { memset(dst, v, n); }
void __aeabi_memset8(void *dst, size_t n, int v) { memset(dst, v, n); }
_Noreturn void abort(void) {
  result[0] = UINT32_MAX;
  for (;;) __asm__ volatile ("wfi");
}

/* Low 64 bits of a product using fixed work and Cortex-M0 32-bit MUL. */
uint64_t __aeabi_lmul(uint64_t a, uint64_t b) {
  uint32_t lo_a = (uint32_t)a, lo_b = (uint32_t)b;
  uint32_t p00 = (lo_a & 65535u) * (lo_b & 65535u);
  uint32_t p01 = (lo_a & 65535u) * (lo_b >> 16);
  uint32_t p10 = (lo_a >> 16) * (lo_b & 65535u);
  uint32_t p11 = (lo_a >> 16) * (lo_b >> 16);
  uint32_t mid = (p00 >> 16) + (p01 & 65535u) + (p10 & 65535u);
  uint32_t high = p11 + (p01 >> 16) + (p10 >> 16) + (mid >> 16)
    + (uint32_t)(a >> 32) * lo_b + (uint32_t)(b >> 32) * lo_a;
  return ((uint64_t)high << 32) | (mid << 16) | (p00 & 65535u);
}

void __aeabi_memmove(void *dst, const void *src, size_t n) { memmove(dst, src, n); }
