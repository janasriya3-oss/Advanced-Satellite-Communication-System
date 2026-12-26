clc;
clear;
close all;

% BPSK signal generation
N = 1000;
data = randi([0 1],1,N);
tx = 2*data - 1;

% Rayleigh fading channel
h = sqrt((randn(1,N).^2 + randn(1,N).^2)/2);

% AWGN noise
SNR_dB = 10;
SNR = 10^(SNR_dB/10);
noise = randn(1,N)/sqrt(2*SNR);

% Received signal
rx = h.*tx + noise;

% Channel equalization
eq = rx./h;

% Demodulation
detected = eq > 0;

% BER calculation
errors = sum(data ~= detected);
BER = errors/N;

fprintf('Rayleigh Channel Simulation\n');
fprintf('SNR = %.2f dB\n',SNR_dB);
fprintf('Total bits = %d\n',N);
fprintf('Bit errors = %d\n',errors);
fprintf('BER = %.6f\n',BER);

% Plot
figure;

subplot(3,1,1);
stem(tx(1:50),'filled');
title('Transmitted BPSK Signal');
grid on;

subplot(3,1,2);
plot(h(1:50));
title('Rayleigh Fading Amplitude');
grid on;

subplot(3,1,3);
stem(rx(1:50),'filled');
title('Received Signal with Rayleigh Fading');
grid on;
