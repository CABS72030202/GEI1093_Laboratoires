%Mechanical parameters
Jm = 0.014;
Jl = 0.05;
Bml = 0.25;
ks = 0.3;


Am = [0        0        1          0;
      0        0        0          1;
     -ks/Jm   +ks/Jm   -Bml/Jm    +Bml/Jm;
     +ks/Jl   -Ks/Jl   +Bml/Jl    -Bml/Jl ];

Bm = [0; 0; 1/Jm; 0];

Cm = eye(4);
Dm = zeros(4,1);

sysm = ss(Am,Bm,Cm,Dm);

% discretization 
sysdm = c2d(sysm, 10e-6, 'tustin') ; 

Amd = sysdm.A;
Bmd = sysdm.B;
Cmd = sysdm.C;
Dmd = sysdm.D;

save('MEC.mat')