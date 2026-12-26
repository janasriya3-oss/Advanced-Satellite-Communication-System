
clc;
clear;
close all;

% STEP 20: RAIN ATTENUATION MODEL

% Satellite parameters
fc = 12e9;
Pt = 20;
Gt = 30;
Gr = 40;
FSPL = 205.10;

% Rain model assumptions
rain_rate = 25;       % mm/hour
k = 0.018;
alpha = 1.2;
rain_path = 3;        % km

% Specific attenuation
gamma_r = k * rain_rate^alpha;

% Total rain attenuation
rain_loss = gamma_r * rain_path;

% Received power without rain
Pt_dBm = 10*log10(Pt*1000);

Pr_clear = Pt_dBm + Gt + Gr - FSPL;

% Received power with rain
Pr_rain = Pr_clear - rain_loss;

% Display results
disp('SATELLITE RAIN ATTENUATION ANALYSIS');

fprintf('Carrier Frequency = %.2f GHz\n',fc/1e9);
fprintf('Rain Rate = %.2f mm/hr\n',rain_rate);
fprintf('Specific Attenuation = %.4f dB/km\n',gamma_r);
fprintf('Rain Attenuation = %.4f dB\n',rain_loss);

fprintf('Received Power without Rain = %.2f dBm\n',Pr_clear);
fprintf('Received Power with Rain = %.2f dBm\n',Pr_rain);

% Plot comparison
figure;

bar([Pr_clear Pr_rain]);

set(gca,'XTickLabel',{'Clear Sky','Rain Condition'});

ylabel('Received Power (dBm)');
title('Rain Attenuation Impact on Satellite Signal');
grid on;

% Rain rate impact
R = 0:5:100;
attenuation = k .* R.^alpha .* rain_path;

figure;

plot(R,attenuation,'b','LineWidth',2);

xlabel('Rain Rate (mm/hour)');
ylabel('Rain Attenuation (dB)');
title('Rain Attenuation vs Rain Rate');

grid on;

disp('Rain Attenuation Simulation Completed');

