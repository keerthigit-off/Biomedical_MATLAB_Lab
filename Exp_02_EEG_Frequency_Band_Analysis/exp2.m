%% EXPERIMENT 2: EEG FREQUENCY BAND ANALYSIS

clear;
close all;
clc;

%% STEP 2: GENERATE EEG SIGNAL

fs = 256;                 % Sampling frequency
duration = 10;             % Signal duration in seconds

t = 0:1/fs:duration-1/fs;  % Time vector

eeg = sin(2*pi*10*t) + ...
    0.5*sin(2*pi*20*t) + ...
    0.3*sin(2*pi*3*t);

%% STEP 3: PLOT EEG SIGNAL

figure;
plot(t,eeg);

grid on;
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Generated EEG Signal');

%% STEP 4: REMOVE TREND

eeg = detrend(eeg);
figure;

plot(t,eeg);

grid on;
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Detrended EEG Signal');

%% STEP 5: POWER SPECTRAL DENSITY

[pxx,f] = pwelch(eeg,[],[],[],fs);
figure;

plot(f,pxx);

grid on;
xlabel('Frequency (Hz)');
ylabel('Power');
title('EEG Power Spectral Density');

%% STEP 6: DEFINE EEG FREQUENCY BANDS

bandNames = {'Delta','Theta','Alpha','Beta','Gamma'};

bandLimits = [0.5 4;
    4 8;
    8 13;
    13 30;
    30 100];

%% STEP 7: CALCULATE BAND POWER

bandPower = zeros(1,5);

for i = 1:5

    idx = f >= bandLimits(i,1) & ...
        f < bandLimits(i,2);

    bandPower(i) = trapz(f(idx),pxx(idx));

end
bandPower

%% STEP 8: ABSOLUTE BAND POWER

figure;

bar(bandPower);

grid on;

set(gca,'XTick',1:5,'XTickLabel',bandNames);

xlabel('EEG Frequency Bands');
ylabel('Power');
title('Absolute EEG Band Power');

%% STEP 9: RELATIVE BAND POWER

totalPower = sum(bandPower);

relativePower = 100 * bandPower / totalPower;

disp(relativePower);
relativePower

%% STEP 10: RELATIVE POWER PIE CHART

figure;

pie(relativePower,bandNames);

title('Relative EEG Band Power');