clc;
clear;
close all;

N = 100000;
SNR_dB = 0:2:20;

BER_AWGN = zeros(size(SNR_dB));
BER_Rayleigh = zeros(size(SNR_dB));

data = randi([0 1],1,N);
tx = 2*data - 1;

for k = 1:length(SNR_dB)

    SNR = 10^(SNR_dB(k)/10);

    % AWGN channel
    noise1 = randn(1,N)/sqrt(2*SNR);
    rx1 = tx + noise1;
    detect1 = rx1 > 0;

    BER_AWGN(k) = sum(data ~= detect1)/N;

    % Rayleigh channel
    h = sqrt((randn(1,N).^2 + randn(1,N).^2)/2);

    noise2 = randn(1,N)/sqrt(2*SNR);
    rx2 = h.*tx + noise2;

    equalized = rx2./h;
    detect2 = equalized > 0;

    BER_Rayleigh(k) = sum(data ~= detect2)/N;

end

figure;

semilogy(SNR_dB,BER_AWGN,'-o','LineWidth',2);
hold on;

semilogy(SNR_dB,BER_Rayleigh,'-s','LineWidth',2);

grid on;

xlabel('SNR (dB)');
ylabel('Bit Error Rate');

title('AWGN vs Rayleigh Channel Performance');

legend('AWGN','Rayleigh');
