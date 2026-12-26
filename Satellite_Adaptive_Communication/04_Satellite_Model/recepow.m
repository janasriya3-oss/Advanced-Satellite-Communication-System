clc;
clear;
close all;

% Satellite Link Budget

Pt_W = 20;

% Convert Watt to dBm
Pt_dBm = 10*log10(Pt_W*1000);

Gt = 30;
Gr = 40;

FSPL = 205.10;

% Received Power
Pr = Pt_dBm + Gt + Gr - FSPL;

disp('SATELLITE LINK BUDGET');

fprintf('Transmit Power = %.2f dBm\n',Pt_dBm);
fprintf('Transmitter Gain = %.2f dBi\n',Gt);
fprintf('Receiver Gain = %.2f dBi\n',Gr);
fprintf('Path Loss = %.2f dB\n',FSPL);

fprintf('Received Power = %.2f dBm\n',Pr);
