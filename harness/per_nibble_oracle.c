/*
 * Per-nibble timing oracle for PQClean HQC-128 base_mul.
 *
 * Each run fixes one nibble position of operand `a` (TARGET_NIBBLE_POS,
 * 0..15), picks a random nibble VALUE (0..15) per measurement, patches
 * `a` so the target position equals that value, and times one base_mul
 * call with rdtscp. At the end we compute the max pairwise Welch t
 * across the 16 value classes. A large |t| at a given position means
 * base_mul leaks the value of that nibble.
 *
 * base_mul is `static` in gf2x.c, so we compile it in via `#include
 * "gf2x.c"` instead of patching the upstream source.
 *
 * The test targets the Day-5 mechanism hypothesis:
 *   Step 1 of base_mul (flat 16-iter loop on the low nibble) compiles to
 *   branchless cmove -> position 0 should NOT leak.
 *   Step 2 (nested loop on the upper 15 nibbles) compiles to a 15-cmp
 *   secret-dependent branch chain -> positions 1..15 should leak.
 *   With -mllvm -x86-cmov-converter=false, Step 2 also uses cmove and
 *   none of the positions should leak.
 *
 * Build:
 *   clang -O3 [-mllvm -x86-cmov-converter=false] \
 *     -DTARGET_NIBBLE_POS=N \
 *     -I algos/hqc-pqclean \
 *     harness/per_nibble_oracle.c \
 *     -o oracle_pos$N.exe -lbcrypt
 */

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#ifdef _WIN32
# include <windows.h>
# include <bcrypt.h>
#endif

#include <x86intrin.h>  /* __rdtsc, __rdtscp */

/* Single-TU compile: pulls in static base_mul from gf2x.c. */
#include "gf2x.c"

#ifndef N_MEASUREMENTS
# define N_MEASUREMENTS 200000
#endif
#ifndef N_WARMUP
# define N_WARMUP 1000
#endif
#ifndef TARGET_NIBBLE_POS
# define TARGET_NIBBLE_POS 0
#endif

#define NIBBLE_SHIFT (4 * TARGET_NIBBLE_POS)
#define NIBBLE_MASK  (0xfULL << NIBBLE_SHIFT)

static void rng_bytes(uint8_t *out, size_t n) {
#ifdef _WIN32
    BCryptGenRandom(NULL, out, (ULONG)n, 0x00000002 /* BCRYPT_USE_SYSTEM_PREFERRED_RNG */);
#else
    extern int getentropy(void *, size_t);
    getentropy(out, n);
#endif
}

static uint64_t rng_u64(void) {
    uint64_t x;
    rng_bytes((uint8_t *)&x, sizeof(x));
    return x;
}

static uint8_t rng_nibble(void) {
    return (uint8_t)(rng_u64() & 0xf);
}

static inline uint64_t cycles_now(void) {
    unsigned aux;
    return __rdtscp(&aux);
}

typedef struct {
    uint64_t n;
    long double sum;
    long double sum_sq;
    uint64_t cmin;
    uint64_t cmax;
} class_stats_t;

static class_stats_t classes[16];

static void classes_init(void) {
    for (int i = 0; i < 16; i++) {
        classes[i].n = 0;
        classes[i].sum = 0.0L;
        classes[i].sum_sq = 0.0L;
        classes[i].cmin = UINT64_MAX;
        classes[i].cmax = 0;
    }
}

static void classes_record(int class_id, uint64_t cycles) {
    class_stats_t *c = &classes[class_id];
    c->n += 1;
    c->sum += (long double)cycles;
    c->sum_sq += (long double)cycles * (long double)cycles;
    if (cycles < c->cmin) c->cmin = cycles;
    if (cycles > c->cmax) c->cmax = cycles;
}

static long double class_mean(int i) {
    return classes[i].n ? classes[i].sum / (long double)classes[i].n : 0.0L;
}

static long double class_var(int i) {
    if (classes[i].n < 2) return 0.0L;
    long double m = class_mean(i);
    long double n = (long double)classes[i].n;
    /* sample variance */
    return (classes[i].sum_sq - n * m * m) / (n - 1.0L);
}

/* Welch's t between class i and class j */
static long double welch_t(int i, int j) {
    long double mi = class_mean(i), mj = class_mean(j);
    long double vi = class_var(i),  vj = class_var(j);
    long double ni = (long double)classes[i].n, nj = (long double)classes[j].n;
    if (ni < 2 || nj < 2) return 0.0L;
    long double denom = sqrtl(vi / ni + vj / nj);
    if (denom == 0.0L) return 0.0L;
    return (mi - mj) / denom;
}

/* ----- main ----- */
int main(int argc, char **argv) {
    setvbuf(stdout, NULL, _IOLBF, 0);

    const char *tag = (argc > 1) ? argv[1] : "default";
    printf("[oracle] tag=%s pos=%d N=%d warmup=%d\n",
           tag, TARGET_NIBBLE_POS, N_MEASUREMENTS, N_WARMUP);

    classes_init();

    /* Set up two operand buffers. We pick `a` per-measurement (to vary the
     * targeted nibble); `b` is fixed-random (it doesn't affect the leak
     * mechanism — base_mul's window-equality test is on `a`'s nibbles). */
    uint64_t a_word = 0;
    uint64_t b_word = rng_u64();
    uint64_t out[2] = {0, 0};

    /* Warmup. */
    for (int i = 0; i < N_WARMUP; i++) {
        a_word = rng_u64();
        base_mul(out, a_word, b_word);
    }

    /* Measurement loop: pick a random nibble class, set the target position to
     * that value (preserving the rest of `a` as random bits), measure cycles. */
    for (int i = 0; i < N_MEASUREMENTS; i++) {
        uint8_t cls = rng_nibble();
        a_word = rng_u64();
        a_word = (a_word & ~NIBBLE_MASK) | ((uint64_t)cls << NIBBLE_SHIFT);

        /* Read TSC, call base_mul, read TSC again. The unsigned subtraction
         * gives the cycle delta even if the TSC wraps (which it won't in 32 bits
         * during a single base_mul, ~thousands of cycles). */
        uint64_t t0 = cycles_now();
        base_mul(out, a_word, b_word);
        uint64_t t1 = cycles_now();

        uint64_t dt = t1 - t0;

        /* Drop obvious outliers (preempted, interrupted) — anything > 4× the
         * median expected time. base_mul on x86-64 is ~80-120 cycles typically;
         * we use a generous 10000-cycle ceiling to filter only OS interrupts. */
        if (dt < 10000) {
            classes_record(cls, dt);
        }
    }

    /* Per-class summary. */
    printf("[oracle] per-class summary (target nibble position %d):\n", TARGET_NIBBLE_POS);
    printf("  class    n         mean      var        min  max\n");
    for (int i = 0; i < 16; i++) {
        printf("  %2d     %7llu  %10.2f  %12.2f  %4llu %4llu\n",
               i,
               (unsigned long long)classes[i].n,
               (double)class_mean(i),
               (double)class_var(i),
               (unsigned long long)classes[i].cmin,
               (unsigned long long)classes[i].cmax);
    }

    /* Pairwise Welch's t. We care about the maximum |t| across all (i,j) pairs;
     * if any pair exceeds the dudect "definitely not CT" threshold of 10, the
     * position leaks. */
    long double max_abs_t = 0.0L;
    int max_i = 0, max_j = 0;
    for (int i = 0; i < 16; i++) {
        for (int j = i + 1; j < 16; j++) {
            long double t = welch_t(i, j);
            long double abs_t = t < 0 ? -t : t;
            if (abs_t > max_abs_t) {
                max_abs_t = abs_t;
                max_i = i;
                max_j = j;
            }
        }
    }

    /* Threshold-based verdict, matching dudect's published thresholds. */
    const char *verdict;
    if (max_abs_t > 10.0L)      verdict = "DEFINITELY NOT CT";
    else if (max_abs_t > 4.5L)  verdict = "PROBABLY NOT CT";
    else                        verdict = "MAYBE CT";

    printf("[oracle] max pairwise |t| = %.2f  (between class %d and class %d) -> %s\n",
           (double)max_abs_t, max_i, max_j, verdict);
    printf("[oracle] tag=%s pos=%d max_t=%.2f verdict=%s\n",
           tag, TARGET_NIBBLE_POS, (double)max_abs_t, verdict);

    /* Use `out` so the optimizer doesn't elide the call entirely. */
    if (out[0] == 0xdeadbeefULL && out[1] == 0xcafef00dULL) {
        printf("(unreachable, just keeps the compiler honest)\n");
    }
    return 0;
}
