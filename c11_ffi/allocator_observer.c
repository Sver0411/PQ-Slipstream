/* Host-only instrumentation, excluded from the protocol library. */
#include <errno.h>
#include <stdatomic.h>
#include <stdint.h>
#include <stdlib.h>
static atomic_uint_fast64_t observed;
static atomic_int measuring;
static void count(void) {
  if (atomic_load(&measuring))
    atomic_fetch_add(&observed, 1);
}
uint64_t count_allocations_start(void) {
  atomic_store(&observed, 0);
  atomic_store(&measuring, 1);
  return 0;
}
uint64_t count_allocations_stop(void) {
  atomic_store(&measuring, 0);
  return atomic_load(&observed);
}

#ifdef __APPLE__
#include <malloc/malloc.h>
void *malloc(size_t n) {
  count();
  return malloc_zone_malloc(malloc_default_zone(), n);
}
void *calloc(size_t n, size_t m) {
  count();
  return malloc_zone_calloc(malloc_default_zone(), n, m);
}
void *realloc(void *p, size_t n) {
  count();
  return malloc_zone_realloc(
      p ? malloc_zone_from_ptr(p) : malloc_default_zone(), p, n);
}
void *aligned_alloc(size_t a, size_t n) {
  count();
  return malloc_zone_memalign(malloc_default_zone(), a, n);
}
int posix_memalign(void **p, size_t a, size_t n) {
  if (a < sizeof(void *) || (a & (a - 1)))
    return EINVAL;
  count();
  void *q = malloc_zone_memalign(malloc_default_zone(), a, n);
  if (!q)
    return ENOMEM;
  *p = q;
  return 0;
}
#else
void *__real_malloc(size_t);
void *__real_calloc(size_t, size_t);
void *__real_realloc(void *, size_t);
void *__real_aligned_alloc(size_t, size_t);
int __real_posix_memalign(void **, size_t, size_t);
void *__wrap_malloc(size_t n) {
  count();
  return __real_malloc(n);
}
void *__wrap_calloc(size_t n, size_t m) {
  count();
  return __real_calloc(n, m);
}
void *__wrap_realloc(void *p, size_t n) {
  count();
  return __real_realloc(p, n);
}
void *__wrap_aligned_alloc(size_t a, size_t n) {
  count();
  return __real_aligned_alloc(a, n);
}
int __wrap_posix_memalign(void **p, size_t a, size_t n) {
  count();
  return __real_posix_memalign(p, a, n);
}
#endif
