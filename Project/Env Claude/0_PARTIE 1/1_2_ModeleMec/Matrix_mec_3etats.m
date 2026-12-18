%% Matrix_mec_3etats.m  (partie 1 - modele mecanique de l'A53)
% Modele a deux masses de l'enonce, 3 etats et 2 entrees :
%   x = [wm ; wL ; theta_s]   (theta_s = theta_m - theta_L, torsion de l'arbre)
%   u = [Te ; TL]             (Te = kt*ia sur le rotor, TL couple resistif sur la charge)
%
%   Jm dwm/dt = Te - Ks*theta_s - Bml*(wm - wL)
%   JL dwL/dt = Ks*theta_s + Bml*(wm - wL) - TL
%   dtheta_s/dt = wm - wL
%
% Differences avec Matrix_mec.m (fourni, 4 etats) :
%  - 3 etats au lieu de 4 : la torsion remplace les deux angles, plus besoin du
%    modulo 2*pi (qui cree un saut de couple Ks*2*pi quand un seul angle reboucle)
%  - TL est une entree separee appliquee a la CHARGE (enonce, section 3.2) ; le
%    modele fourni l'applique au rotor (u - C).
% Les coefficients utilises par l'A53 sont dans vitis/partie1/a53/mech_coeffs.h,
% generes par outils_partie1/gen_coeffs.py avec exactement ces equations.

Jm  = 0.014;   % kg.m^2
Jl  = 0.05;    % kg.m^2
Bml = 0.25;    % N.m.s/rad
ks  = 0.3;     % N.m/rad
Ts_meca = 10e-6;  % pas de l'A53 (enonce)

Am3 = [ -Bml/Jm   +Bml/Jm   -ks/Jm ;
        +Bml/Jl   -Bml/Jl   +ks/Jl ;
           1         -1        0   ];
Bm3 = [ 1/Jm     0    ;
          0    -1/Jl  ;
          0      0    ];
Cm3 = eye(3);
Dm3 = zeros(3,2);

sysd3 = c2d(ss(Am3, Bm3, Cm3, Dm3), Ts_meca, 'tustin');
Amd3 = sysd3.A;  Bmd3 = sysd3.B;  Cmd3 = sysd3.C;  Dmd3 = sysd3.D;

% Avec Tustin, l'etat discret n'est pas exactement l'etat physique :
% les sorties physiques sont y = Cmd3*x + Dmd3*u (c'est ce que publie l'A53).
fprintf('Mode de torsion : wn = %.3f rad/s, poles continus : %s\n', ...
        sqrt(ks*(1/Jm + 1/Jl)), mat2str(eig(Am3).', 4));
save('MEC_3etats.mat', 'Amd3', 'Bmd3', 'Cmd3', 'Dmd3', 'Ts_meca');
