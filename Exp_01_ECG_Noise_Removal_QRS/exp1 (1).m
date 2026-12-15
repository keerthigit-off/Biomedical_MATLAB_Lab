
%% EXPERIMENT 1: ECG NOISE REMOVAL AND QRS DETECTION

clc;
clear;
close all;

%% STEP 1: INPUT PARAMETERS

fs = 360;                    
filename = 'ecg_sample.mat'; 

%% STEP 2: LOAD ECG SIGNAL

load(filename);

% Convert ECG into a column vector
ecg = double(ecg(:));

% Create time values
t = (0:length(ecg)-1)/fs;

% Display basic information
disp('ECG Signal Information');
fprintf('Number of samples = %d\n',length(ecg));
fprintf('Signal duration = %.2f seconds\n',t(end));

%% STEP 3: DISPLAY RAW ECG

figure;
plot(t,ecg,'k');
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Raw ECG Signal');

%% STEP 4: REMOVE DC COMPONENT

ecg0 = ecg - mean(ecg);

%% STEP 5: APPLY BAND-PASS FILTER

lowCut = 5;
highCut = 15;
filterOrder = 4;

[b,a] = butter(filterOrder,[lowCut highCut]/(fs/2),'bandpass');

ecgFiltered = filtfilt(b,a,ecg0);

% Display filtered ECG
figure;
plot(t,ecgFiltered);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Filtered ECG Signal');

%% STEP 6: QRS ENHANCEMENT

% Differentiate ECG
dECG = [0; diff(ecgFiltered)];

% Square the signal
squared = dECG.^2;

% Moving window integration
integrationWindow = round(0.150*fs);

integrated = movmean(squared,integrationWindow);

% Display enhanced ECG
figure;
plot(t,integrated);
grid on;
xlabel('Time (s)');
ylabel('Integrated Energy');
title('QRS Enhancement');

%% STEP 7: DETECT QRS PEAKS

threshold = 0.35*max(integrated);

minimumDistance = round(0.25*fs);

[~,qrsLocs] = findpeaks(integrated,...
    'MinPeakHeight',threshold,...
    'MinPeakDistance',minimumDistance);

%% STEP 8: DISPLAY DETECTED QRS

figure;
plot(t,ecgFiltered,'b');
hold on;

plot(t(qrsLocs),ecgFiltered(qrsLocs),'ro',...
    'MarkerFaceColor','r');

grid on;
xlabel('Time (s)');
ylabel('ECG Amplitude');
title('Detected QRS Complexes');
legend('Filtered ECG','Detected QRS');

%% STEP 9: CALCULATE HEART RATE

RR = diff(qrsLocs)/fs;

if isempty(RR)
    HR = NaN;
    meanRR = NaN;
else
    meanRR = mean(RR);
    HR = 60/meanRR;
end

%% STEP 10: DISPLAY RESULTS

disp(' ');
disp('===== FINAL OBSERVATIONS =====');

fprintf('Sampling frequency = %.2f Hz\n',fs);
fprintf('Filter range = %.2f to %.2f Hz\n',lowCut,highCut);
fprintf('Detected QRS complexes = %d\n',length(qrsLocs));
fprintf('Mean RR interval = %.4f seconds\n',meanRR);
fprintf('Estimated heart rate = %.2f bpm\n',HR);





