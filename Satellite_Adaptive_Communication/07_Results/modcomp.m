
clc;
clear;
close all;

% Modulation Performance Comparison

N = 100000;
SNR_dB = 0:2:20;

BER_BPSK = zeros(size(SNR_dB));
BER_QPSK = zeros(size(SNR_dB));
BER_16QAM = zeros(size(SNR_dB));

for k = 1:length(SNR_dB)

    gamma = 10^(SNR_dB(k)/10);

    % BPSK
    b1 = randi([0 1],1,N);
    tx1 = 2*b1-1;

    noise1 = randn(1,N)/sqrt(2*gamma);
    rx1 = tx1+noise1;

    BER_BPSK(k) = sum(b1 ~= (rx1>0))/N;

    % QPSK
    b2 = randi([0 1],1,2*N);

    I = 2*b2(1:2:end)-1;
    Q = 2*b2(2:2:end)-1;

    tx2 = (I+1i*Q)/sqrt(2);

    noise2 = sqrt(1/(2*gamma))* ...
        (randn(1,N)+1i*randn(1,N));

    rx2 = tx2+noise2;

    detected2 = zeros(1,2*N);
    detected2(1:2:end) = real(rx2)>0;
    detected2(2:2:end) = imag(rx2)>0;

    BER_QPSK(k) = sum(b2 ~= detected2)/(2*N);

    % 16-QAM
    b3 = randi([0 1],1,4*N);
    bits = reshape(b3,4,N);

    levels = [-3 -1 3 1];

    Ii = 2*bits(1,:)+bits(2,:);
    Qi = 2*bits(3,:)+bits(4,:);

    tx3 = (levels(Ii+1)+1i*levels(Qi+1))/sqrt(10);

    noise3 = sqrt(1/(2*gamma))* ...
        (randn(1,N)+1i*randn(1,N));

    rx3 = tx3+noise3;

    [~,di] = min(abs(real(rx3)*sqrt(10)-levels'),[],1);
    [~,dq] = min(abs(imag(rx3)*sqrt(10)-levels'),[],1);

    di = di-1;
    dq = dq-1;

    detected3 = zeros(4,N);

    detected3(1,:) = floor(di/2);
    detected3(2,:) = mod(di,2);
    detected3(3,:) = floor(dq/2);
    detected3(4,:) = mod(dq,2);

    detected3 = reshape(detected3,1,4*N);

    BER_16QAM(k) = sum(b3 ~= detected3)/(4*N);

end

% Performance graph
figure;

semilogy(SNR_dB,BER_BPSK,'bo-','LineWidth',2);
hold on;

semilogy(SNR_dB,BER_QPSK,'rs-','LineWidth',2);

semilogy(SNR_dB,BER_16QAM,'g^-','LineWidth',2);

grid on;

xlabel('SNR (Es/N0) in dB');
ylabel('Bit Error Rate');

title('Modulation Performance Comparison');

legend('BPSK','QPSK','16-QAM');

