clc;
clear;
close all;

% SATELLITE COMMUNICATION PARAMETERS

fc = 12e9;              % Carrier frequency (Hz)
h = 35786e3;            % Satellite altitude (m)
BW = 10e6;              % Bandwidth (Hz)
Pt = 20;                % Transmit power (W)
T = 290;                % Temperature (K)

% Modulation techniques
modulation = {'BPSK','QPSK','16-QAM'};

% Display parameters
disp('SATELLITE SYSTEM PARAMETERS');

fprintf('Carrier Frequency: %.2f GHz\n',fc/1e9);
fprintf('Satellite Altitude: %.0f km\n',h/1000);
fprintf('Bandwidth: %.2f MHz\n',BW/1e6);
fprintf('Transmit Power: %.2f W\n',Pt);
fprintf('Temperature: %.0f K\n',T);

disp('Modulation Techniques:');
disp(modulation);
