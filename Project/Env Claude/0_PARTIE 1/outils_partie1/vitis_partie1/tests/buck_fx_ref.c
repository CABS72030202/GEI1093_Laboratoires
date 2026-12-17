/* buck_fx_ref.c : voir buck_fx_ref.h. Doit rester identique, bit pour bit, à
 * buck_model.vhd + sim_core.vhd (même ordre des calculs, mêmes arrondis). */
#include "buck_fx_ref.h"
#include "buck_fx_coeffs.h"
#include <stdint.h>

typedef __int128 i128;
#define XMAX ((((int64_t)1) << (BFX_WX - 1)) - 1)
#define XMIN (-(((int64_t)1) << (BFX_WX - 1)))

static int64_t rsh(i128 a, int s) { return (int64_t)((a + (((i128)1) << (s - 1))) >> s); }
static int64_t satx(int64_t v) { return v > XMAX ? XMAX : (v < XMIN ? XMIN : v); }
static int32_t sat32(int64_t v) { return v > 2147483647LL ? 2147483647 : (v < -2147483648LL ? (int32_t)(-2147483647 - 1) : (int32_t)v); }

void bfx_reset(bfx_t *m)
{
    *m = (bfx_t){0};
}

int bfx_step(bfx_t *m)
{
    int tick = (m->k % 50U) == 0U;
    if (tick) {
        /* instantané des sorties (dernier pas complété) et prise en compte de wm */
        m->ia_out = sat32(rsh(m->y3_last, BFX_FCC + BFX_FS - 16));
        m->il_out = sat32(rsh(-(i128)m->x_used[0], BFX_FS - 16));
        m->vc_out = sat32(rsh(m->x_used[1], BFX_FS - 16));
        m->s_out = m->s_last; m->d_out = m->d;
        m->e = satx(rsh((i128)m->omega_reg * BFX_KE_Q, 16 + BFX_KE_FRAC - BFX_FS));
        m->tick_cnt++;
    }
    if (m->pwm_cnt == 0U) {
        m->duty_active = m->duty_reg > 250U ? 250U : m->duty_reg;
    }
    int s = m->pwm_cnt < m->duty_active;

    /* itération 1 : tension de la diode avec l'ancien état de la diode */
    int md = 2 * s + m->d;
    i128 y1 = (i128)BFX_K1[md] + (i128)BFX_E1[md] * m->e;
    for (int j = 0; j < 3; j++) y1 += (i128)BFX_C1[md][j] * m->x[j];
    int dn = (y1 <= (i128)BFX_Y_SEUIL);

    /* itération 2 : nouvel état et mesure de ia avec le bon jeu de matrices */
    md = 2 * s + dn;
    i128 y3 = (i128)BFX_K3[md] + (i128)BFX_E3[md] * m->e;
    for (int j = 0; j < 3; j++) y3 += (i128)BFX_C3[md][j] * m->x[j];
    int64_t xn[3];
    for (int i = 0; i < 3; i++) {
        i128 a = (i128)BFX_KV[md][i] + (i128)BFX_BE[md][i] * m->e;
        for (int j = 0; j < 3; j++) a += (i128)BFX_DA[md][i][j] * m->x[j];
        xn[i] = satx(m->x[i] + rsh(a, BFX_FCA));
    }
    for (int i = 0; i < 3; i++) { m->x_used[i] = m->x[i]; m->x[i] = xn[i]; }
    m->y3_last = (int64_t)y3; /* |ia| < 2048 A (état saturé) => |y3| < 2^61 */
    m->d = dn; m->s_last = s;
    m->pwm_cnt = (m->pwm_cnt + 1U == 250U) ? 0U : m->pwm_cnt + 1U;
    m->k++;
    return tick;
}
