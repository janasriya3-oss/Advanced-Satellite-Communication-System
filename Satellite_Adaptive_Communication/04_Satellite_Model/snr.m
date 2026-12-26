clc;
clear;
close all;

% SNR Calculation

Pr = -92.09;
BW = 10e6;

% Thermal noise power
Noise = -174 + 10*log10(BW);

% Signal to Noise Ratio
SNR = Pr - Noise;

disp('SATELLITE SNR ANALYSIS');

fprintf('Received Power = %.2f dBm\n',Pr);
fprintf('Bandwidth = %.2f MHz\n',BW/1e6);
fprintf('Noise Power = %.2f dBm\n',Noise);
fprintf('SNR = %.2f dB\n',SNR);
