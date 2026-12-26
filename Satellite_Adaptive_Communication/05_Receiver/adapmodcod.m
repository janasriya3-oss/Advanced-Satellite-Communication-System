
clc;
clear;
close all;

% STEP 23: ADAPTIVE MODULATION AND CODING

SNR_values = 0:2:30;

bits_per_symbol = zeros(size(SNR_values));
coding_rate = zeros(size(SNR_values));
throughput = zeros(size(SNR_values));

modulation = cell(size(SNR_values));

for k = 1:length(SNR_values)

    SNR = SNR_values(k);

    if SNR < 5

        modulation{k} = 'BPSK';
        bits_per_symbol(k) = 1;
        coding_rate(k) = 0.5;

    elseif SNR < 12

        modulation{k} = 'QPSK';
        bits_per_symbol(k) = 2;
        coding_rate(k) = 0.5;

    elseif SNR < 20

        modulation{k} = '16-QAM';
        bits_per_symbol(k) = 4;
        coding_rate(k) = 0.75;

    else

        modulation{k} = '16-QAM';
        bits_per_symbol(k) = 4;
        coding_rate(k) = 1;

    end

    % Normalized spectral efficiency
    throughput(k) = ...
        bits_per_symbol(k)*coding_rate(k);

end

% Display results
disp('ADAPTIVE MODULATION AND CODING');

for k = 1:length(SNR_values)

    fprintf('SNR: %2d dB | Modulation: %s | Rate: %.2f | Efficiency: %.2f bits/symbol\n', ...
        SNR_values(k), modulation{k}, ...
        coding_rate(k), throughput(k));

end

% Plot 1: Modulation selection
figure;

stairs(SNR_values,bits_per_symbol,'LineWidth',2);

grid on;
xlabel('SNR (dB)');
ylabel('Bits per Symbol');
title('Adaptive Modulation Selection');

% Plot 2: Spectral efficiency
figure;

plot(SNR_values,throughput,'ro-','LineWidth',2);

grid on;
xlabel('SNR (dB)');
ylabel('Spectral Efficiency (bits/symbol)');
title('Adaptive Modulation and Coding Performance');

