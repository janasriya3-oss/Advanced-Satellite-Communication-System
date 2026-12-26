clc;
clear;
close all;

% Adaptive Modulation System

SNR = 11.91;

disp('ADAPTIVE MODULATION SYSTEM');
fprintf('Input SNR = %.2f dB\n',SNR);

if SNR < 5
    modulation = 'BPSK';
    bits = 1;

elseif SNR < 12
    modulation = 'QPSK';
    bits = 2;

elseif SNR < 20
    modulation = '16-QAM';
    bits = 4;

else
    modulation = '64-QAM';
    bits = 6;
end

fprintf('Selected Modulation: %s\n',modulation);
fprintf('Bits per Symbol: %d\n',bits);

disp('Adaptive Selection Successful');
