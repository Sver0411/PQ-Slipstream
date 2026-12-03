/* Independent interop oracle for the Rust-generated records. Test code only. */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <openssl/crypto.h>
#include <openssl/evp.h>
#include <openssl/hmac.h>
#include <openssl/kdf.h>
#include <openssl/provider.h>

#define CHECK(c) do { if (!(c)) { \
    fprintf(stderr, "OpenSSL interop: record %u, line %d failed (%s)\n", \
            record, __LINE__, #c); return 1; } } while (0)
#define READ(p,n) CHECK(fread((p), 1, (n), stdin) == (size_t)(n))
#define SAME(a,b,n) CHECK(memcmp((a), (b), (n)) == 0)

int main(void) {
    unsigned record = 0;
    EVP_MD *sha = EVP_MD_fetch(NULL, "SHA256", NULL);
    CHECK(sha != NULL);
    printf("libcrypto %s provider %s\n", OPENSSL_VERSION_STR,
           OSSL_PROVIDER_get0_name(EVP_MD_get0_provider(sha)));
    CHECK(strcmp(OPENSSL_VERSION_STR, OpenSSL_version(OPENSSL_VERSION_STRING)) == 0);
    EVP_MD_free(sha);
    unsigned char header[4];
    size_t got;
    while ((got = fread(header, 1, sizeof header, stdin)) != 0) {
        int length = header[0] + 256 * header[1];
        int naad = header[2] + 256 * header[3];
        unsigned char key[32], peer[32], point[32], shared[32], salt[13], iv[12];
        unsigned char aad[1024], plain[1024], ct[1024], tag[16], hash[32], mac[32], okm[42];
        unsigned char result[1040];
        CHECK(got == sizeof header && length <= 1024 && naad <= 1024);
        READ(key, 32); READ(peer, 32); READ(point, 32); READ(shared, 32); READ(salt, 13); READ(iv, 12);
        READ(aad, naad); READ(plain, length); READ(hash, 32); READ(mac, 32); READ(okm, 42);
        READ(ct, length); READ(tag, 16);

        unsigned int n = 0;
        CHECK(EVP_Digest(plain, length, result, &n, EVP_sha256(), NULL) == 1 && n == 32);
        SAME(result, hash, 32);
        CHECK(HMAC(EVP_sha256(), key, 32, plain, length, result, &n) && n == 32);
        SAME(result, mac, 32);

        EVP_PKEY_CTX *kdf = EVP_PKEY_CTX_new_id(EVP_PKEY_HKDF, NULL);
        CHECK(kdf && EVP_PKEY_derive_init(kdf) > 0);
        CHECK(EVP_PKEY_CTX_set_hkdf_md(kdf, EVP_sha256()) > 0);
        CHECK(EVP_PKEY_CTX_set1_hkdf_salt(kdf, salt, sizeof salt) > 0);
        CHECK(EVP_PKEY_CTX_set1_hkdf_key(kdf, key, sizeof key) > 0);
        CHECK(EVP_PKEY_CTX_add1_hkdf_info(kdf, aad, naad) > 0);
        size_t outlen = sizeof okm;
        CHECK(EVP_PKEY_derive(kdf, result, &outlen) > 0 && outlen == sizeof okm);
        SAME(result, okm, sizeof okm);
        EVP_PKEY_CTX_free(kdf);

        EVP_PKEY *sk = EVP_PKEY_new_raw_private_key(EVP_PKEY_X25519, NULL, key, 32);
        EVP_PKEY *pk = EVP_PKEY_new_raw_private_key(EVP_PKEY_X25519, NULL, peer, 32);
        CHECK(sk && pk);
        outlen = 32;
        CHECK(EVP_PKEY_get_raw_public_key(pk, result, &outlen) == 1 && outlen == 32);
        SAME(result, point, 32);
        EVP_PKEY_CTX *dh = EVP_PKEY_CTX_new(sk, NULL);
        CHECK(dh && EVP_PKEY_derive_init(dh) > 0 && EVP_PKEY_derive_set_peer(dh, pk) > 0);
        CHECK(EVP_PKEY_derive(dh, result, &outlen) > 0 && outlen == 32);
        SAME(result, shared, 32);
        EVP_PKEY_CTX_free(dh);
        EVP_PKEY_free(sk);
        EVP_PKEY_free(pk);

        EVP_CIPHER_CTX *cipher = EVP_CIPHER_CTX_new();
        CHECK(cipher && EVP_EncryptInit_ex(cipher, EVP_chacha20_poly1305(), NULL, key, iv) == 1);
        int written, tail;
        CHECK(EVP_EncryptUpdate(cipher, NULL, &written, aad, naad) == 1);
        CHECK(EVP_EncryptUpdate(cipher, result, &written, plain, length) == 1);
        CHECK(EVP_EncryptFinal_ex(cipher, result + written, &tail) == 1 && written + tail == length);
        SAME(result, ct, length);
        CHECK(EVP_CIPHER_CTX_ctrl(cipher, EVP_CTRL_AEAD_GET_TAG, 16, result) == 1);
        SAME(result, tag, 16);
        EVP_CIPHER_CTX_free(cipher);
        record++;
    }
    CHECK(!ferror(stdin) && record == 16);
    printf("%s: %u records matched SHA-256, HMAC, HKDF, X25519, and ChaCha20-Poly1305\n",
           OpenSSL_version(OPENSSL_VERSION), record);
    return 0;
}
