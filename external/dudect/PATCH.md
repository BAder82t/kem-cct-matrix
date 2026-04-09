# dudect.h - vendoring notes

Upstream: https://github.com/oreparaz/dudect
Licence: public domain, see header of `dudect.h`

## Local patch: Windows randombytes port

Upstream `dudect.h::randombytes` opens `/dev/urandom` and sleeps in a
retry loop on failure. On Windows mingw, `/dev/urandom` never exists
and the harness silently wedges in an infinite `open / sleep(1)` loop
with zero CPU use. Running dudect against a Windows-mingw-built harness
therefore hangs indefinitely without any error.

This vendored copy adds a `#ifdef _WIN32` branch that uses
`BCryptGenRandom(BCRYPT_USE_SYSTEM_PREFERRED_RNG)` instead. The Linux
path is unchanged.

Link the resulting harness with `-lbcrypt` on Windows. The Linux build
needs no extra libraries.

```c
#ifdef _WIN32
#include <windows.h>
#include <bcrypt.h>
void randombytes(uint8_t *x, size_t how_much) {
  while (how_much > 0) {
    ULONG chunk = (how_much > 0x40000000UL) ? 0x40000000UL : (ULONG)how_much;
    NTSTATUS s = BCryptGenRandom(NULL, x, chunk, 0x00000002);
    if (s != 0) { Sleep(10); continue; }
    x += chunk; how_much -= chunk;
  }
}
#else
/* original /dev/urandom implementation */
#endif
```

The patch is about 20 lines. It's not been upstreamed; if you want the
unmodified version, pull dudect.h directly from
https://github.com/oreparaz/dudect.
