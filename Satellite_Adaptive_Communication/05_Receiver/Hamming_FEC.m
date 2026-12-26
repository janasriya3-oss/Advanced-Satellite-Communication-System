
clc;
clear;
close all;

% STEP 22: HAMMING (7,4) ERROR CORRECTION

% Original data
data = [1 0 1 1];

% Hamming encoder
% Positions: P1 P2 D1 P3 D2 D3 D4

encoded = zeros(1,7);

encoded(3) = data(1);
encoded(5) = data(2);
encoded(6) = data(3);
encoded(7) = data(4);

% Calculate parity bits
encoded(1) = mod(encoded(3)+encoded(5)+encoded(7),2);
encoded(2) = mod(encoded(3)+encoded(6)+encoded(7),2);
encoded(4) = mod(encoded(5)+encoded(6)+encoded(7),2);

% Introduce one bit error
received = encoded;
received(5) = mod(received(5)+1,2);

% Syndrome calculation
s1 = mod(received(1)+received(3)+received(5)+received(7),2);
s2 = mod(received(2)+received(3)+received(6)+received(7),2);
s4 = mod(received(4)+received(5)+received(6)+received(7),2);

error_position = s1 + 2*s2 + 4*s4;

% Error correction
corrected = received;

if error_position > 0
    corrected(error_position) = ...
        mod(corrected(error_position)+1,2);
end

% Extract original data
decoded = corrected([3 5 6 7]);

% Display
disp('HAMMING ERROR CORRECTION');

disp('Original Data:');
disp(data);

disp('Encoded Data:');
disp(encoded);

disp('Received Data with Error:');
disp(received);

disp('Corrected Data:');
disp(corrected);

disp('Decoded Data:');
disp(decoded);

fprintf('Error Position = %d\n',error_position);

if isequal(data,decoded)
    disp('ERROR CORRECTED SUCCESSFULLY');
else
    disp('DECODING FAILED');
end

