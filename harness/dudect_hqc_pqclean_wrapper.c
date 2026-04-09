/*
 * dudect harness for PQClean HQC-128 vect_mul.
 *
 * vect_mul calls karatsuba recursively down to base_mul at the leaves.
 * For VEC_N_SIZE_64=277 that's roughly 1500 base_mul calls per vect_mul,
 * which is enough for dudect's fixed-vs-random t-test to resolve the
 * secret-dependent cycle differences introduced by compiler miscompile
 * of base_mul's nibble loop.
 *
 * Class 0: random a1 every measurement.
 * Class 1: fixed a1 (env var KEMCCT_FIXED_SECRET, default 0xA5).
 * a2 is always random.
 *
 * Build:
 *   $CC $OPT \
 *     -I ../algos/hqc-pqclean -I ../external/dudect \
 *     dudect_hqc_pqclean_wrapper.c ../algos/hqc-pqclean/gf2x.c \
 *     -o hqc_$CC_$OPT.exe -lbcrypt
 *
 * Only gf2x.c is needed from PQClean. Its headers (parameters.h, gf2x.h,
 * api.h) are self-contained.
 */

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define DUDECT_IMPLEMENTATION
#include "dudect.h"

#include "parameters.h"  /* VEC_N_SIZE_64 = 277 for HQC-128 */
#include "gf2x.h"        /* PQCLEAN_HQC128_CLEAN_vect_mul */

#define A1_WORDS   VEC_N_SIZE_64
#define A2_WORDS   VEC_N_SIZE_64
#define OUT_WORDS  VEC_N_SIZE_64

#define A1_BYTES   (A1_WORDS  * sizeof(uint64_t))
#define A2_BYTES   (A2_WORDS  * sizeof(uint64_t))

/* Per-measurement input layout: [ A1_BYTES ][ A2_BYTES ] */
#define CHUNK_SIZE (A1_BYTES + A2_BYTES)

/* Karatsuba over 277 qwords is expensive. Keep per-batch samples small
 * so input_data stays bounded. Dudect runs many batches. */
#define NUMBER_MEASUREMENTS 2000

/* Cap total batches so a leaky cell finishes in bounded wall time. */
#define MAX_BATCHES 30

static uint8_t fixed_secret_a1[A1_BYTES];

/* dudect callbacks (external linkage required) */

void prepare_inputs(dudect_config_t *c, uint8_t *input_data,
                    uint8_t *classes) {
    randombytes(input_data, c->number_measurements * c->chunk_size);

    for (size_t i = 0; i < c->number_measurements; i++) {
        classes[i] = randombit();
        if (classes[i] == 1) {
            memcpy(input_data + i * c->chunk_size, fixed_secret_a1, A1_BYTES);
        }
    }
}

uint8_t do_one_computation(uint8_t *data) {
    uint64_t a1[A1_WORDS];
    uint64_t a2[A2_WORDS];
    uint64_t out[OUT_WORDS];

    memcpy(a1, data,            A1_BYTES);
    memcpy(a2, data + A1_BYTES, A2_BYTES);
    memset(out, 0, sizeof(out));

    PQCLEAN_HQC128_CLEAN_vect_mul(out, a1, a2);

    /* Fold the output so the optimizer can't drop the call. */
    uint8_t acc = 0;
    const uint8_t *p = (const uint8_t *)out;
    for (size_t i = 0; i < sizeof(out); i++) acc ^= p[i];
    return acc;
}

int main(void) {
    /* Line-buffer stdout so redirected logs stay up-to-date mid-run. */
    setvbuf(stdout, NULL, _IOLBF, 0);

    /* The secret pattern itself doesn't matter; dudect only needs it
     * fixed across Class 1. KEMCCT_FIXED_SECRET lets us re-run with
     * different values to confirm a finding isn't seed-specific. */
    const char *seed_env = getenv("KEMCCT_FIXED_SECRET");
    uint8_t seed_byte = seed_env ? (uint8_t)strtoul(seed_env, NULL, 0) : 0xA5;
    for (size_t i = 0; i < sizeof(fixed_secret_a1); i++) {
        fixed_secret_a1[i] = (uint8_t)(seed_byte ^ (i & 0xFF));
    }

    dudect_config_t config = {
        .chunk_size          = CHUNK_SIZE,
        .number_measurements = NUMBER_MEASUREMENTS,
    };

    dudect_ctx_t ctx;
    dudect_init(&ctx, &config);

    dudect_state_t state = DUDECT_NO_LEAKAGE_EVIDENCE_YET;
    for (int i = 0; i < MAX_BATCHES; i++) {
        state = dudect_main(&ctx);
        if (state != DUDECT_NO_LEAKAGE_EVIDENCE_YET) break;
    }

    dudect_free(&ctx);
    return (state == DUDECT_LEAKAGE_FOUND) ? 1 : 0;
}
