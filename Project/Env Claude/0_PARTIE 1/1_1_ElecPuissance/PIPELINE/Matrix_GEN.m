%Parameters initialization
%Electric motor parameters
R = 0.00908;
L = 420e-6;
%Buck Parameters
Lb = 1e-4;
Cb = 30e-4;
Vdc =100;

%Pas de calcul
Ts_fournis = 10e-6;  % pas du script fourni par le prof
Ts_fpga    = 200e-9; % pas du modele du buck sur le FPGA (enonce, partie 1.1)


%Switch equivalent resistor value
Roff = 1e6;
Ron  = 1e-3;

%Number of switches in the circuit
nbofswitches = 2;

%switches state matrix computation
n=1:2^nbofswitches;

%All possible switches state table generation
nbdiodes = nbofswitches;
TTs = zeros(nbdiodes,2^nbdiodes);
TTbin2 = zeros(nbdiodes,2^nbdiodes);

for  i = 1:nbdiodes
    if i==1
    TTs(i, 1:((2^nbdiodes)/(2^i)))= 0;
    TTs(i, 2^nbdiodes/(2^i)+1 :2^nbdiodes) = 1;
    else
    TTs(i, (2^nbdiodes)/(2^i)+1 :((2^i)-1)*(2^nbdiodes)/(2^i)) = TTs((i-1), (2^nbdiodes)/(2^(i-1))+1 :2^nbdiodes);
    TTs(i, :) = xor(TTs(i,:), TTs(i-1,:));
    end
end

TTbin=TTs;

%% Matrice Generation 
% Initilization for model 
Rsw = [Roff Ron];

R_sw1 = Rsw(1);
R_sw2 = Rsw(1);

sps = power_analyze('Buck_SPS','structure');

x = length(sps.A(:,1));
y = length(sps.B(1,:));
xx = length(sps.C(:,1));
yy = length(sps.D(1,:));


% Computation of all matrices and states
for i = n 
loc_sw = TTs(:,i);

R_sw1= Rsw(loc_sw(1)+1);
R_sw2= Rsw(loc_sw(2)+1);

sps = power_analyze('Buck_SPS','structure');

A = sps.A;
B = sps.B;
C = sps.C;
D = sps.D;

sysc = ss(A,B,C,D);

% discretization 
sysd = c2d(sysc, Ts_fpga, 'tustin') ; 

Ad = sysd.A;
Bd = sysd.B;
Cd = sysd.C;
Dd = sysd.D;

[x, y] = size(A);
[w, z] = size(B);
[xx, yy] = size(C);
[ww, zz] = size(D);

up =x*(i-1)+1;
up2 = up+x-1;

up3 = w*(i-1)+1;
up4 = up3+w-1;

up5 =xx*(i-1)+1;
up6 = up5+xx-1;

up7 = ww*(i-1)+1;
up8 = up7+ww-1;

Aj(up:up2,1:y)   = Ad;
Bj(up3:up4,1:z)  = Bd;
Cj(up5:up6,1:yy) = Cd;
Dj(up7:up8,1:zz) = Dd;

end

save('BUCK_200ns.mat')