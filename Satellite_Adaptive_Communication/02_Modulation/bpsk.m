clc;
clear;
close all;

% Digital Data Generation
N = 20;

data = randi([0 1], 1, N);

% BPSK Modulation
% Bit 0 -> -1
% Bit 1 -> +1

bpsk_signal = 2*data - 1;

disp('TRANSMITTED BINARY DATA');
disp(data);

disp('BPSK MODULATED SIGNAL');
disp(bpsk_signal);

% Plot the signals
figure;

subplot(2,1,1);
stem(data, 'filled');
title('Input Binary Data');
xlabel('Bit Index');
ylabel('Bit Value');
grid on;

subplot(2,1,2);
stem(bpsk_signal, 'filled');
title('BPSK Modulated Symbols');
xlabel('Symbol Index');
ylabel('Amplitude');
grid on;
