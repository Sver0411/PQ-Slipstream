#!/bin/sh
# Run identical full-protocol handshakes against streaming and materialized ML-KEM.
set -eu
cd "$(dirname "$0")/.."
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
case "$(uname -s)" in
    Darwin) gc="-Wl,-dead_strip"; feature="-D_DARWIN_C_SOURCE"; alloc="" ;;
    *) gc="-Wl,--gc-sections"; feature="-D_POSIX_C_SOURCE=200809L"
       alloc="-Wl,--wrap=malloc -Wl,--wrap=calloc -Wl,--wrap=realloc -Wl,--wrap=aligned_alloc -Wl,--wrap=posix_memalign" ;;
esac
for variant in streaming materialized; do
    output="$build/$variant"
    budget=8192
    set --
    if [ "$variant" = materialized ]; then
        set -- --features pq-slipstream/materialized-matrix
        budget=65536
    fi
    cargo test --offline --locked --release --target-dir "$output" -p pq-slipstream --lib "$@" mlkem::tests >&2
    cargo build --offline --locked --release --target-dir "$output" -p pq-slipstream-ffi "$@"
    ${CC:-cc} "$gc" "$feature" $alloc -fno-builtin -O2 -std=c11 -Wall -Wextra -Werror "-DPQS_STACK_BUDGET=$budget" \
        -Ic11_ffi/include c11_ffi/harness.c c11_ffi/esp32c3/consumer.c c11_ffi/stack_call.S c11_ffi/allocator_observer.c c11_ffi/refinement.c c11_ffi/role_watermarks.c \
        "$output/release/libpq_slipstream_ffi.a" -o "$output/harness"
    echo "$variant matrix"
    "$output/harness"
done
