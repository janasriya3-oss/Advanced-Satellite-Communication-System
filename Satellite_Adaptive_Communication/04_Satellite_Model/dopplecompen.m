
clc;
clear;
close all;

% STEP 19: DOPPLER SHIFT COMPENSATION

% System parameters
N = 2000;
Fs = 2e6;
fc = 12e9;
c = 3e8;
velocity = 7500;
SNR_dB = 15;

% Calculate Doppler frequency
fd = (velocity/c)*fc;

% Generate random BPSK data
bits = randi([0 1], 1, N);
tx_signal = 2*bits - 1;

% Time vector
t = (0:N-1)/Fs;

% Add Doppler frequency offset
doppler_phase = exp(1j*2*pi*fd*t);
rx_doppler = tx_signal .* doppler_phase;

% Add complex AWGN noise
SNR = 10^(SNR_dB/10);
noise = sqrt(1/(2*SNR)) * ...
    (randn(1,N) + 1j*randn(1,N));

rx_noisy = rx_doppler + noise;

% Demodulation before compensation
bits_before = real(rx_noisy) > 0;
errors_before = sum(bits ~= bits_before);
BER_before = errors_before/N;

% Doppler compensation
compensation = exp(-1j*2*pi*fd*t);
rx_corrected = rx_noisy .* compensation;

% Demodulation after compensation
bits_after = real(rx_corrected) > 0;
errors_after = sum(bits ~= bits_after);
BER_after = errors_after/N;

% Display results
disp('DOPPLER COMPENSATION RESULTS');

fprintf('Carrier Frequency = %.2f GHz\n',fc/1e9);
fprintf('Doppler Shift = %.2f kHz\n',fd/1000);
fprintf('SNR = %.2f dB\n',SNR_dB);

fprintf('BER Before Compensation = %.5f\n',BER_before);
fprintf('BER After Compensation  = %.5f\n',BER_after);

% Plot results
figure;

subplot(2,2,1);
plot(real(rx_noisy(1:300)), ...
     imag(rx_noisy(1:300)), 'b.');
grid on;
title('Before Doppler Compensation');
xlabel('In-phase');
ylabel('Quadrature');

subplot(2,2,2);
plot(real(rx_corrected(1:300)), ...
     imag(rx_corrected(1:300)), 'r.');
grid on;
title('After Doppler Compensation');
xlabel('In-phase');
ylabel('Quadrature');

subplot(2,2,3);
plot(t(1:200)*1000, real(rx_noisy(1:200)));
grid on;
title('Received Signal Before Compensation');
xlabel('Time (ms)');
ylabel('Amplitude');

subplot(2,2,4);
plot(t(1:200)*1000, real(rx_corrected(1:200)));
grid on;
title('Received Signal After Compensation');
xlabel('Time (ms)');
ylabel('Amplitude');

