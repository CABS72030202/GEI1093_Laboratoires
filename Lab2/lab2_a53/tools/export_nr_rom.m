% EXPORT_NR_ROM  Newton-Raphson seed ROM, identical to nr_lut_init() in algos.c,
% so the Cortex-A53 and the FPGA can be compared bit for bit.
%
%   Address : the 11 bits that follow the leading 1 of the normalized
%             divisor (B << clz(B))
%   Content : X0 = 1/m in Q2.30 (uint32), m = middle of the address interval
%
% Use nr_rom as the "Initial value vector" of the Model Composer ROM block,
% type Unsigned, 32 bits, 30 fractional bits.

NR_LUT_BITS = 11;
N  = 2^NR_LUT_BITS;
i  = (0:N-1).';
m  = 0.5 + (i + 0.5) / (2*N);
nr_rom_int = uint32(round((1 ./ m) * 2^30));          % stored integers
nr_rom     = double(nr_rom_int) / 2^30;               % real values (Q2.30)

fprintf('NR ROM: %d entries, X0 min = %.6f, X0 max = %.6f\n', N, min(nr_rom), max(nr_rom));
% For Model Composer with fixed-point data:
% nr_rom_fi = fi(nr_rom, 0, 32, 30);
