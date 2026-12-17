# Tests sur PC de la partie 1 (gcc). make -f build.mk test : tests unitaires + co-simulation
CC ?= gcc
CFLAGS = -std=c99 -O2 -Wall -Wextra -Wpedantic -Wconversion -Wshadow -I../commun -I../a53 -I../r5_ctrl
EMB = ../a53/mech_model.c ../r5_ctrl/control.c

all: cosim test_unitaires vecteurs trace

cosim: cosim.c buck_fx_ref.c $(EMB)
	$(CC) -std=gnu99 -O2 -Wall -I. -I../commun -I../a53 -I../r5_ctrl -o $@ cosim.c buck_fx_ref.c $(EMB) -lm

vecteurs: vecteurs.c buck_fx_ref.c $(EMB)
	$(CC) -std=gnu99 -O2 -Wall -I. -I../commun -I../a53 -I../r5_ctrl -o $@ vecteurs.c buck_fx_ref.c $(EMB) -lm

trace: trace.c buck_fx_ref.c $(EMB)
	$(CC) -std=gnu99 -O2 -Wall -I. -I../commun -I../a53 -I../r5_ctrl -o $@ trace.c buck_fx_ref.c $(EMB) -lm

test_unitaires: test_unitaires.c $(EMB)
	$(CC) $(CFLAGS) -o $@ test_unitaires.c $(EMB) -lm

test: all
	./test_unitaires
	./cosim cosim.csv 5.0

clean:
	rm -f cosim test_unitaires vecteurs trace *.csv
