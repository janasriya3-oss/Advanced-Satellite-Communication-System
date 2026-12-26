clc;
clear;
close all;

% Satellite communication parameters

fc = 12e9;
h = 35786e3;
c = 3e8;

% Free Space Path Loss

FSPL = 20*log10((4*pi*h*fc)/c);

% Display result

disp('SATELLITE FREE SPACE PATH LOSS');

fprintf('Frequency = %.2f GHz\n',fc/1e9);

fprintf('Distance = %.2f km\n',h/1000);

fprintf('FSPL = %.2f dB\n',FSPL);
