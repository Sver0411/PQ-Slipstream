idf_component_register(SRCS "../consumer.c" INCLUDE_DIRS "${PQS_REPO}/c11_ffi/include")
target_compile_options(${COMPONENT_LIB} PRIVATE -std=c11 -fstack-usage)
target_link_libraries(${COMPONENT_LIB} PUBLIC "${PQS_RUST_ARCHIVE}")
