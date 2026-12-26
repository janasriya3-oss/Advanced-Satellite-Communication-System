clc;
clear;
close all;

% 16-QAM Modulation

N = 10000;

% Generate 4 bits per symbol
data = randi([0 1],1,4*N);

% Reshape into groups of 4
bits = reshape(data,4,N);

% Convert bits into decimal indices
weights = [8;4;2;1];
indices = weights' * bits;

% 16-QAM Gray mapping
levels = [-3 -1 3 1];

I = levels(floor(indices/4)+1);
Q = levels(mod(indices,4)+1);

% Normalize average power
tx = (I + 1i*Q)/sqrt(10);

% AWGN channel
SNR_dB = 20;
gamma = 10^(SNR_dB/10);

noise = sqrt(1/(2*gamma))* ...
    (randn(1,N)+1i*randn(1,N));

rx = tx + noise;

% Plot constellation
figure;

plot(real(tx),imag(tx),'bo');
hold on;
plot(real(rx(1:1000)),imag(rx(1:1000)),'r.');

grid on;
axis equal;

xlabel('In-phase');
ylabel('Quadrature');

title('16-QAM Constellation Diagram');

legend('Transmitted','Received');
