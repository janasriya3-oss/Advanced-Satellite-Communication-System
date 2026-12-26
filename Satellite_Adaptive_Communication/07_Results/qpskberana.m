clc;
clear;
close all;

% QPSK BER vs SNR Analysis

N = 100000;

SNR_dB = 0:2:20;

BER = zeros(size(SNR_dB));
BER_theory = zeros(size(SNR_dB));

% Generate random binary data
data = randi([0 1],1,2*N);

% QPSK mapping
I = 2*data(1:2:end)-1;
Q = 2*data(2:2:end)-1;

tx = (I + 1i*Q)/sqrt(2);

for k = 1:length(SNR_dB)

    gamma = 10^(SNR_dB(k)/10);

    % AWGN noise
    noise = sqrt(1/(2*gamma))* ...
        (randn(1,N)+1i*randn(1,N));

    % Received signal
    rx = tx + noise;

    % Demodulation
    I_detect = real(rx)>0;
    Q_detect = imag(rx)>0;

    detected = zeros(1,2*N);

    detected(1:2:end) = I_detect;
    detected(2:2:end) = Q_detect;

    % BER calculation
    errors = sum(data ~= detected);

    BER(k) = errors/(2*N);

    % Theoretical BER
    BER_theory(k) = 0.5*erfc(sqrt(gamma/2));

end

% Display results
disp('QPSK BER ANALYSIS');

for k = 1:length(SNR_dB)

    fprintf('SNR = %2d dB | BER = %.6f\n', ...
        SNR_dB(k),BER(k));

end

% Plot BER graph
figure;

semilogy(SNR_dB,BER,'bo-','LineWidth',2);
hold on;

semilogy(SNR_dB,BER_theory,'r--','LineWidth',2);

grid on;

xlabel('SNR (Es/N0) in dB');
ylabel('Bit Error Rate');

title('QPSK BER Performance Analysis');

legend('Simulated BER','Theoretical BER');
