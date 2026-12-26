
clc;
clear;
close all;

% Step 17: AWGN vs Rayleigh vs Rician

N = 100000;
SNR_dB = 0:2:20;
K_dB = 6;
K = 10^(K_dB/10);

% Generate random BPSK data
bits = randi([0 1], 1, N);
tx = 2*bits - 1;

BER_AWGN = zeros(size(SNR_dB));
BER_Rayleigh = zeros(size(SNR_dB));
BER_Rician = zeros(size(SNR_dB));

for k = 1:length(SNR_dB)

    gamma = 10^(SNR_dB(k)/10);

    % Complex AWGN noise
    noise = sqrt(1/(2*gamma)) * ...
        (randn(1,N) + 1i*randn(1,N));

    % 1. AWGN Channel
    rx_awgn = tx + noise;
    detected_awgn = real(rx_awgn) > 0;

    BER_AWGN(k) = sum(detected_awgn ~= bits)/N;

    % 2. Rayleigh Fading Channel
    h_rayleigh = (randn(1,N) + ...
        1i*randn(1,N))/sqrt(2);

    rx_rayleigh = h_rayleigh.*tx + noise;

    equalized_rayleigh = rx_rayleigh./h_rayleigh;
    detected_rayleigh = real(equalized_rayleigh) > 0;

    BER_Rayleigh(k) = ...
        sum(detected_rayleigh ~= bits)/N;

    % 3. Rician Fading Channel
    h_rician = sqrt(K/(K+1)) + ...
        sqrt(1/(2*(K+1))) * ...
        (randn(1,N) + 1i*randn(1,N));

    rx_rician = h_rician.*tx + noise;

    equalized_rician = rx_rician./h_rician;
    detected_rician = real(equalized_rician) > 0;

    BER_Rician(k) = ...
        sum(detected_rician ~= bits)/N;

end

% Display BER results
disp('SNR     AWGN       Rayleigh      Rician');

for k = 1:length(SNR_dB)
    fprintf('%2d dB   %.5f    %.5f       %.5f\n', ...
        SNR_dB(k), BER_AWGN(k), ...
        BER_Rayleigh(k), BER_Rician(k));
end

% Plot comparison
figure;

semilogy(SNR_dB, BER_AWGN, 'o-b', ...
    'LineWidth', 2);
hold on;

semilogy(SNR_dB, BER_Rayleigh, 's-r', ...
    'LineWidth', 2);

semilogy(SNR_dB, BER_Rician, 'd-g', ...
    'LineWidth', 2);

grid on;

xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
title('AWGN vs Rayleigh vs Rician Channel');

legend('AWGN', 'Rayleigh', 'Rician');

