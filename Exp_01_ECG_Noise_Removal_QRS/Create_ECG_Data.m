
%% CREATE A SAMPLE ECG SIGNAL

clc;
clear;
close all;

% Sampling frequency
fs = 360;

% Create time values for 10 seconds
t = 0:1/fs:10-1/fs;

% Create an empty ECG signal
ecg = zeros(size(t));

% Generate ECG beats
beatTimes = 0.8:1:9.8;

for i = 1:length(beatTimes)

    beat = beatTimes(i);

    % P wave
    ecg = ecg + 0.12*exp(-((t-(beat-0.20))/0.045).^2);

    % Q wave
    ecg = ecg - 0.15*exp(-((t-(beat-0.04))/0.012).^2);

    % R wave
    ecg = ecg + 1.0*exp(-((t-beat)/0.015).^2);

    % S wave
    ecg = ecg - 0.25*exp(-((t-(beat+0.04))/0.015).^2);

    % T wave
    ecg = ecg + 0.30*exp(-((t-(beat+0.28))/0.08).^2);

end

% Add noise
ecg = ecg + 0.04*randn(size(t));

% Save the ECG data
save('ecg_sample.mat','ecg','fs');

% Display ECG
figure;
plot(t,ecg);
grid on;
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Simulated ECG Signal');

disp('ECG file created successfully!');
