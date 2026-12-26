clc;
clear;
close all;

% QPSK Modulation

N = 10000;

% Generate binary data
data = randi([0 1],1,2*N);

% Separate I and Q bits
I = 2*data(1:2:end)-1;
Q = 2*data(2:2:end)-1;

% QPSK symbols
tx = (I + 1i*Q)/sqrt(2);

% AWGN Channel
SNR_dB = 10;
SNR = 10^(SNR_dB/10);

noise = sqrt(1/(2*SNR)) * ...
    (randn(1,N)+1i*randn(1,N));

rx = tx + noise;

% Demodulation
I_detect = real(rx)>0;
Q_detect = imag(rx)>0;

% Recover binary data
detected = zeros(1,2*N);
detected(1:2:end) = I_detect;
detected(2:2:end) = Q_detect;

% BER
errors = sum(data ~= detected);
BER = errors/(2*N);

fprintf('QPSK MODULATION RESULTS\n');
fprintf('Total Bits = %d\n',2*N);
fprintf('SNR = %.2f dB\n',SNR_dB);
fprintf('Bit Errors = %d\n',errors);
fprintf('BER = %.6f\n',BER);

% Constellation Diagram
figure;

plot(real(tx),imag(tx),'bo');
hold on;
plot(real(rx(1:500)),imag(rx(1:500)),'r.');
grid on;

xlabel('In-phase');
ylabel('Quadrature');
title('QPSK Constellation Diagram');

legend('Transmitted','Received');
axis equal;
