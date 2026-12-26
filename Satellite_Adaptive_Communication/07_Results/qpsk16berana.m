
clc;
clear;
close all;

% 16-QAM BER Analysis

N = 100000;
SNR_dB = 0:2:20;
BER = zeros(size(SNR_dB));

levels = [-3 -1 3 1];

% Generate binary data
data = randi([0 1],1,4*N);
bits = reshape(data,4,N);

% Gray-coded 16-QAM mapping
I_index = 2*bits(1,:) + bits(2,:);
Q_index = 2*bits(3,:) + bits(4,:);

I = levels(I_index+1);
Q = levels(Q_index+1);

tx = (I + 1i*Q)/sqrt(10);

for k = 1:length(SNR_dB)

    gamma = 10^(SNR_dB(k)/10);

    % AWGN noise
    noise = sqrt(1/(2*gamma))* ...
        (randn(1,N)+1i*randn(1,N));

    rx = tx + noise;

    % Nearest-level detection
    [~,I_detect] = min(abs(real(rx)*sqrt(10)-levels'),[],1);
    [~,Q_detect] = min(abs(imag(rx)*sqrt(10)-levels'),[],1);

    I_index_rx = I_detect-1;
    Q_index_rx = Q_detect-1;

    % Demodulation
    detected = zeros(4,N);

    detected(1,:) = floor(I_index_rx/2);
    detected(2,:) = mod(I_index_rx,2);
    detected(3,:) = floor(Q_index_rx/2);
    detected(4,:) = mod(Q_index_rx,2);

    detected = reshape(detected,1,4*N);

    % BER calculation
    errors = sum(data ~= detected);
    BER(k) = errors/(4*N);

end

% Display results
disp('16-QAM BER ANALYSIS');

for k = 1:length(SNR_dB)
    fprintf('SNR = %2d dB | BER = %.6f\n', ...
        SNR_dB(k),BER(k));
end

% Plot
figure;
semilogy(SNR_dB,BER,'bo-','LineWidth',2);
grid on;

xlabel('SNR (Es/N0) in dB');
ylabel('Bit Error Rate');
title('16-QAM BER Performance');
legend('Simulated BER');

