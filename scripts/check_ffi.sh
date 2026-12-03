#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
cargo build --offline --locked --release -p pq-slipstream-ffi
case "$(uname -s)" in
    Darwin) gc="-Wl,-dead_strip"; feature="-D_DARWIN_C_SOURCE"; alloc="" ;;
    *) gc="-Wl,--gc-sections"; feature="-D_POSIX_C_SOURCE=200809L"
       alloc="-Wl,--wrap=malloc -Wl,--wrap=calloc -Wl,--wrap=realloc -Wl,--wrap=aligned_alloc -Wl,--wrap=posix_memalign" ;;
esac
${CC:-cc} "$gc" "$feature" $alloc -fno-builtin -std=c11 -Wall -Wextra -Werror -O2 -Ic11_ffi/include c11_ffi/harness.c c11_ffi/esp32c3/consumer.c c11_ffi/stack_call.S c11_ffi/allocator_observer.c c11_ffi/refinement.c c11_ffi/role_watermarks.c target/release/libpq_slipstream_ffi.a -o target/release/ffi_harness
target/release/ffi_harness
