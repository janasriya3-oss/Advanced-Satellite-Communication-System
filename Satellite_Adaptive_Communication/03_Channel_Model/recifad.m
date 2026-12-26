
clc;
clear;
close all;

% Step 1: Generate random BPSK data
N = 100000;
data = randi([0 1], 1, N);

% BPSK modulation
tx = 2*data - 1;

% Step 2: Define SNR and Rician K-factor
SNR_dB = 0:2:20;
K_dB = 6;
K = 10^(K_dB/10);

BER = zeros(size(SNR_dB));

% Step 3: Generate Rician fading channel
h = sqrt(K/(K+1)) + ...
    sqrt(1/(2*(K+1))) * ...
    (randn(1,N) + 1i*randn(1,N));

% Step 4: Simulate transmission
for k = 1:length(SNR_dB)

    gamma = 10^(SNR_dB(k)/10);

    % Complex AWGN
    noise = sqrt(1/(2*gamma)) * ...
        (randn(1,N) + 1i*randn(1,N));

    % Received signal
    rx = h .* tx + noise;

    % Receiver equalization (perfect channel knowledge)
    equalized = rx ./ h;

    % BPSK demodulation
    detected = real(equalized) > 0;

    % BER calculation
    errors = sum(data ~= detected);
    BER(k) = errors/N;
end

% Step 5: Plot BER performance
figure;
semilogy(SNR_dB, BER, 'ro-', ...
    'LineWidth', 2, 'MarkerSize', 7);

grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
title('BPSK over Rician Fading Channel');
legend('Rician Fading, K = 6 dB');

% Step 6: Plot Rician channel envelope
figure;
plot(abs(h(1:1000)), 'b');
grid on;
xlabel('Symbol Index');
ylabel('Channel Amplitude |h|');
title('Rician Fading Channel Envelope');

% Display results
disp('Rician Fading Simulation Completed');
disp('SNR (dB)       BER');
disp([SNR_dB' BER']);

