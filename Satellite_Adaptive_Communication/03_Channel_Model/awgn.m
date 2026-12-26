clc;
clear;
close all;

% BPSK signal generation
N = 1000;
data = randi([0 1],1,N);
tx = 2*data - 1;

% AWGN Channel
SNR_dB = 10;
SNR = 10^(SNR_dB/10);

noise = randn(1,N)/sqrt(2*SNR);

rx = tx + noise;

% Demodulation
detected = rx > 0;

% BER calculation
errors = sum(data ~= detected);
BER = errors/N;

% Display results
fprintf('SNR = %.2f dB\n',SNR_dB);
fprintf('Total bits = %d\n',N);
fprintf('Bit errors = %d\n',errors);
fprintf('BER = %.6f\n',BER);

% Plot
figure;

subplot(2,1,1);
stem(tx(1:50),'filled');
title('Transmitted BPSK Signal');
grid on;

subplot(2,1,2);
stem(rx(1:50),'filled');
title('Received Signal with AWGN');
grid on;
