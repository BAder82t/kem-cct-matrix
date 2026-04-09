/*
 * Wall-clock benchmark for PQCLEAN_HQC128_CLEAN_vect_mul.
 *
 * 10000 calls, reports min/median/mean/max with a 5% trimmed mean to
 * drop OS-interrupt outliers. Build the same source three times with
 * different CFLAGS to compare:
 *
 *   clang -O3                                       -> unpatched
 *   clang -O3 -mllvm -x86-cmov-converter=false      -> patched
 *   gcc   -O3                                       -> gcc baseline
 */

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "parameters.h"
#include "gf2x.h"

#ifdef _WIN32
#include <windows.h>
static double now_sec(void) {
    LARGE_INTEGER c, f;
    QueryPerformanceCounter(&c);
    QueryPerformanceFrequency(&f);
    return (double)c.QuadPart / (double)f.QuadPart;
}
#else
static double now_sec(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}
#endif

#define N_CALLS 10000
#define N_WARMUP 100

static int cmp_double(const void *a, const void *b) {
    double da = *(const double *)a, db = *(const double *)b;
    return (da > db) - (da < db);
}

int main(int argc, char **argv) {
    setvbuf(stdout, NULL, _IOLBF, 0);

    const char *label = (argc > 1) ? argv[1] : "bench_vect_mul";
    printf("[bench] label=%s VEC_N_SIZE_64=%d N=%d warmup=%d\n",
           label, (int)VEC_N_SIZE_64, N_CALLS, N_WARMUP);

    /* Same input data for every binary so we compare apples-to-apples. */
    uint64_t a[VEC_N_SIZE_64], b[VEC_N_SIZE_64], o[VEC_N_SIZE_64];
    for (size_t i = 0; i < VEC_N_SIZE_64; i++) {
        a[i] = i * 0x9E3779B97F4A7C15ULL;
        b[i] = ~a[i];
    }

    /* Warmup. */
    for (int i = 0; i < N_WARMUP; i++) {
        PQCLEAN_HQC128_CLEAN_vect_mul(o, a, b);
    }

    /* Per-call timings. */
    double *samples = (double *)calloc(N_CALLS, sizeof(double));
    if (!samples) { fprintf(stderr, "calloc failed\n"); return 1; }

    uint64_t acc = 0;
    for (int i = 0; i < N_CALLS; i++) {
        double t0 = now_sec();
        PQCLEAN_HQC128_CLEAN_vect_mul(o, a, b);
        double t1 = now_sec();
        samples[i] = (t1 - t0) * 1e9; /* nanoseconds */
        acc ^= o[0]; /* prevent dead-code elimination */
    }

    /* Sort to get median + min + max + trimmed mean. */
    qsort(samples, N_CALLS, sizeof(double), cmp_double);

    double min = samples[0];
    double max = samples[N_CALLS - 1];
    double median = samples[N_CALLS / 2];

    /* Trimmed mean: drop 5% on each end to remove OS interrupts / context switches */
    int trim = N_CALLS / 20;
    double sum_trim = 0.0;
    for (int i = trim; i < N_CALLS - trim; i++) sum_trim += samples[i];
    double mean_trim = sum_trim / (double)(N_CALLS - 2 * trim);

    /* Untrimmed mean for comparison */
    double sum_all = 0.0;
    for (int i = 0; i < N_CALLS; i++) sum_all += samples[i];
    double mean_all = sum_all / (double)N_CALLS;

    printf("[bench] %s ns/call  min=%.0f median=%.0f mean_5pct_trim=%.0f mean_all=%.0f max=%.0f\n",
           label, min, median, mean_trim, mean_all, max);
    printf("[bench] acc=%016llx\n", (unsigned long long)acc);

    free(samples);
    return 0;
}
