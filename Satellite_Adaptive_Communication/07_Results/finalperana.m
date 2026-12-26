
clc;
clear;
close all;

% STEP 25: FINAL PERFORMANCE ANALYSIS

SNR_dB = 0:2:20;
gamma = 10.^(SNR_dB/10);

% Theoretical BER for BPSK and QPSK
BER_BPSK = 0.5*erfc(sqrt(gamma));

BER_QPSK = 0.5*erfc(sqrt(gamma));

% Approximate Gray-coded 16-QAM BER
BER_16QAM = (3/8)*erfc(sqrt(gamma/5));

% Spectral efficiency
Efficiency = [1 2 4];

% Display results
disp('FINAL RESEARCH PERFORMANCE ANALYSIS');

fprintf('\nSNR     BPSK BER       QPSK BER       16-QAM BER\n');

for k = 1:length(SNR_dB)

    fprintf('%2d     %.6e     %.6e     %.6e\n', ...
        SNR_dB(k),BER_BPSK(k), ...
        BER_QPSK(k),BER_16QAM(k));

end

% Graph 1: BER comparison
figure;

semilogy(SNR_dB,BER_BPSK,'bo-','LineWidth',2);
hold on;

semilogy(SNR_dB,BER_QPSK,'rs--','LineWidth',2);

semilogy(SNR_dB,BER_16QAM,'g^-','LineWidth',2);

grid on;

xlabel('SNR (dB)');
ylabel('Bit Error Rate');

title('Final Modulation Performance Comparison');

legend('BPSK','QPSK','16-QAM');

% Graph 2: Spectral efficiency
figure;

bar(Efficiency);

set(gca,'XTickLabel',{'BPSK','QPSK','16-QAM'});

ylabel('Bits per Symbol');
title('Spectral Efficiency Comparison');

grid on;

disp('FINAL ANALYSIS COMPLETED');

