
clc;
clear;
close all;

% Satellite Doppler Shift Simulation

fc = 12e9;
c = 3e8;
velocity = 7500;

% Doppler frequency shift
fd = (velocity/c)*fc;

% Time vector
t = 0:0.000001:0.001;

% Original signal
original_signal = cos(2*pi*fc*t);

% Doppler shifted signal
received_signal = cos(2*pi*(fc+fd)*t);

% Display results
disp('SATELLITE DOPPLER ANALYSIS');

fprintf('Carrier Frequency = %.2f GHz\n',fc/1e9);
fprintf('Relative Velocity = %.2f m/s\n',velocity);
fprintf('Doppler Shift = %.2f kHz\n',fd/1000);

% Plot Doppler effect using baseband-equivalent frequencies
figure;

subplot(2,1,1);
plot(t*1000,cos(2*pi*1000*t));
grid on;
title('Original Baseband Signal');
xlabel('Time (ms)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t*1000,cos(2*pi*(1000+fd)*t));
grid on;
title('Doppler Shifted Baseband Signal');
xlabel('Time (ms)');
ylabel('Amplitude');

