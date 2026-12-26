
clc;
clear;
close all;

% STEP 24: END TO END SATELLITE COMMUNICATION

N = 10000;
SNR_dB = 15;

% 1. Transmitter
data = randi([0 1],1,N);

% Adaptive modulation selection
if SNR_dB < 5
    M = 2;
    modulation = 'BPSK';
elseif SNR_dB < 12
    M = 4;
    modulation = 'QPSK';
else
    M = 16;
    modulation = '16-QAM';
end

% 2. Modulation
if M == 2

    tx = 2*data-1;

elseif M == 4

    data = data(1:2*floor(N/2));
    I = 2*data(1:2:end)-1;
    Q = 2*data(2:2:end)-1;
    tx = (I+1i*Q)/sqrt(2);

else

    data = data(1:4*floor(N/4));
    bits = reshape(data,4,[]);
    levels = [-3 -1 3 1];

    Ii = 2*bits(1,:)+bits(2,:);
    Qi = 2*bits(3,:)+bits(4,:);

    tx = (levels(Ii+1)+1i*levels(Qi+1))/sqrt(10);

end

% 3. Satellite channel
fc = 12e9;
c = 3e8;
velocity = 7500;

fd = (velocity/c)*fc;

Fs = 2e6;
t = (0:length(tx)-1)/Fs;

doppler = exp(1i*2*pi*fd*t);

% Rician fading
K = 10^(6/10);

h = sqrt(K/(K+1)) + ...
    sqrt(1/(2*(K+1)))* ...
    (randn(size(tx))+1i*randn(size(tx)));

% AWGN
gamma = 10^(SNR_dB/10);

noise = sqrt(1/(2*gamma))* ...
    (randn(size(tx))+1i*randn(size(tx)));

% Received signal
rx = h.*tx.*doppler + noise;

% 4. Receiver compensation
rx_comp = rx.*exp(-1i*2*pi*fd*t);

% Channel equalization
rx_eq = rx_comp./h;

% 5. Demodulation
if M == 2

    detected = real(rx_eq)>0;

elseif M == 4

    detected = zeros(size(data));
    detected(1:2:end) = real(rx_eq)>0;
    detected(2:2:end) = imag(rx_eq)>0;

else

    z = rx_eq*sqrt(10);

    [~,di] = min(abs(real(z)-levels'),[],1);
    [~,dq] = min(abs(imag(z)-levels'),[],1);

    di = di-1;
    dq = dq-1;

    recovered = zeros(4,length(tx));

    recovered(1,:) = floor(di/2);
    recovered(2,:) = mod(di,2);
    recovered(3,:) = floor(dq/2);
    recovered(4,:) = mod(dq,2);

    detected = reshape(recovered,1,[]);
end

% 6. BER calculation
errors = sum(data~=detected);
BER = errors/length(data);

% 7. Results
disp('END TO END SATELLITE COMMUNICATION');

fprintf('Modulation = %s\n',modulation);
fprintf('SNR = %.2f dB\n',SNR_dB);
fprintf('Doppler Shift = %.2f kHz\n',fd/1000);
fprintf('Total Bits = %d\n',length(data));
fprintf('Bit Errors = %d\n',errors);
fprintf('BER = %.6f\n',BER);

% 8. Graphs
figure;

subplot(2,1,1);
plot(real(tx(1:min(100,length(tx)))),'b');
grid on;
title('Transmitted Signal');
xlabel('Symbol');
ylabel('Amplitude');

subplot(2,1,2);
plot(real(rx_eq(1:min(100,length(rx_eq)))),'r');
grid on;
title('Received Signal After Compensation');
xlabel('Symbol');
ylabel('Amplitude');

figure;

bar([errors length(data)-errors]);
set(gca,'XTickLabel',{'Errors','Correct Bits'});
title('End-to-End Transmission Performance');
ylabel('Number of Bits');
grid on;

disp('END TO END SIMULATION COMPLETED');

