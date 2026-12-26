
clc;
clear;
close all;

% COMPLETE SATELLITE LINK BUDGET

% 1. Satellite parameters
Pt_W = 20;
Pt_dBm = 10*log10(Pt_W*1000);

Gt_dBi = 30;
Gr_dBi = 40;

fc = 12e9;
distance_km = 35786;
c = 3e8;

% 2. Free Space Path Loss
FSPL = 20*log10(4*pi*distance_km*1000*fc/c);

% 3. Rain attenuation (illustrative model)
rain_rate = 25;
k = 0.018;
alpha = 1.2;
rain_path = 3;

specific_attenuation = k*(rain_rate^alpha);
rain_loss = specific_attenuation*rain_path;

% 4. Received power
Pr_clear = Pt_dBm + Gt_dBi + Gr_dBi - FSPL;
Pr_rain = Pr_clear - rain_loss;

% 5. Noise power
Bandwidth = 10e6;
Noise_dBm = -174 + 10*log10(Bandwidth);

% 6. SNR calculation
SNR_clear = Pr_clear - Noise_dBm;
SNR_rain = Pr_rain - Noise_dBm;

% 7. Display results
fprintf('\n--- SATELLITE LINK BUDGET ---\n');

fprintf('Transmitter Power : %.2f dBm\n',Pt_dBm);
fprintf('Free Space Loss   : %.2f dB\n',FSPL);
fprintf('Rain Attenuation  : %.2f dB\n',rain_loss);
fprintf('Clear Sky Rx Power: %.2f dBm\n',Pr_clear);
fprintf('Rain Rx Power     : %.2f dBm\n',Pr_rain);
fprintf('Noise Power       : %.2f dBm\n',Noise_dBm);
fprintf('Clear Sky SNR     : %.2f dB\n',SNR_clear);
fprintf('Rain SNR          : %.2f dB\n',SNR_rain);

% 8. Plot received power
figure;
bar([Pr_clear Pr_rain]);
set(gca,'XTickLabel',{'Clear Sky','Rain'});
ylabel('Received Power (dBm)');
title('Satellite Received Power Comparison');
grid on;

% 9. Plot SNR
figure;
bar([SNR_clear SNR_rain]);
set(gca,'XTickLabel',{'Clear Sky','Rain'});
ylabel('SNR (dB)');
title('Satellite SNR Comparison');
grid on;

