#!/bin/sh
# Banc d'integration Partie 1 + Partie 2 (PC Linux ou WSL, gcc).
# Usage : sh executer.sh <dossier contenant buck_fx_ref.c, buck_fx_ref.h, buck_fx_coeffs.h>
# Exemple : sh executer.sh ../../vitis/partie1/tests
set -e
T=${1:?"donner le dossier de buck_fx_ref.c"}
ICI=$(cd "$(dirname "$0")" && pwd)
B=$(mktemp -d)
mkdir -p "$B/a53" "$B/r5"
# Copies de travail : sur PC, la barriere ARM "dmb sy" et "wfi" sont remplacees.
for d in a53:a53_meca r5:r5_ctrl; do
  dst=${d%%:*}; src=${d##*:}
  cp "$ICI/../$src/src/"*.c "$ICI/../$src/src/"*.h "$B/$dst/"
  sed -i 's/__asm__ volatile ("dmb sy" ::: "memory");/__sync_synchronize();/; s/__asm__ volatile ("wfi");/;/' "$B/$dst/sync_shared.h" "$B/$dst/main.c"
done
cp "$ICI/tu_a53.c" "$B/a53/"; cp "$ICI/tu_r5.c" "$B/r5/"
S="$ICI/stubs"
gcc -std=c99 -O2 -DSYNC_TEST_MODE=0 -I"$B/a53" -I"$S" -c "$B/a53/tu_a53.c" -o "$B/tu_a53.o"
gcc -std=c99 -O2 -I"$B/a53" -c "$B/a53/mech_model.c" -o "$B/mech.o"
gcc -std=c99 -O2 -DSYNC_TEST_MODE=0 -I"$B/r5" -I"$S" -c "$B/r5/tu_r5.c" -o "$B/tu_r5.o"
gcc -std=c99 -O2 -I"$B/r5" -c "$B/r5/control.c" -o "$B/ctrl.o"
gcc -std=gnu99 -O2 -I"$T" -c "$T/buck_fx_ref.c" -o "$B/bfx.o"
gcc -std=gnu99 -O2 -I"$T" -I"$S" -c "$ICI/harness.c" -o "$B/h.o"
gcc -O2 -I"$S" -c "$ICI/stubs_impl.c" -o "$B/si.o"
gcc "$B"/h.o "$B"/tu_a53.o "$B"/mech.o "$B"/tu_r5.o "$B"/ctrl.o "$B"/bfx.o "$B"/si.o -lm -o "$B/integ"
"$B/integ" 5
echo "Resultats : integ.csv (t, wref, tl, wL, wm, ia, iL, vC, duty ; un point par 100 us)"
