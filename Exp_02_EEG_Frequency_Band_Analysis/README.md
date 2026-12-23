# Experiment 2: EEG Frequency Band Analysis using MATLAB

## Overview

This experiment focuses on analysing an Electroencephalogram (EEG) signal in the frequency domain using MATLAB. The signal is processed to estimate its Power Spectral Density (PSD), calculate the power of different EEG frequency bands, and visualize the results.

For this experiment, a synthetic EEG signal was generated using MATLAB because a real EEG dataset was not available.

## Aim

To analyse an EEG signal and calculate the absolute and relative power of different frequency bands using MATLAB.

## Objectives

- Generate an EEG signal using MATLAB.
- Remove linear trends from the signal.
- Estimate Power Spectral Density using Welch's method.
- Identify the five major EEG frequency bands.
- Calculate absolute and relative band power.
- Visualize the results using graphs.

## Tools Used

- MATLAB
- Signal Processing Toolbox

## EEG Frequency Bands

| Frequency Band | Frequency Range |
|---|---:|
| Delta | 0.5–4 Hz |
| Theta | 4–8 Hz |
| Alpha | 8–13 Hz |
| Beta | 13–30 Hz |
| Gamma | 30–100 Hz |

## Methodology

### 1. Generate EEG Signal

A synthetic EEG signal was created by combining three sine waves representing Delta, Alpha, and Beta frequency components.

### 2. Signal Visualization

The generated EEG signal was plotted to observe its amplitude variations over time.

### 3. Detrending

The `detrend()` function was used to remove the linear trend from the signal.

### 4. Power Spectral Density (PSD)

The `pwelch()` function was used to estimate the Power Spectral Density of the EEG signal using Welch's method.

### 5. Frequency Band Power Calculation

The `trapz()` function was used to calculate the absolute power within each EEG frequency band.

### 6. Relative Power Calculation

Relative power was calculated as the percentage contribution of each frequency band's power to the total calculated band power.

### 7. Visualization

Bar and pie charts were used to visualize the absolute and relative power of the EEG frequency bands.

## MATLAB Code

```matlab
%% EXPERIMENT 2: EEG FREQUENCY BAND ANALYSIS

clear;
close all;
clc;

%% GENERATE EEG SIGNAL

fs = 256;
duration = 10;
t = 0:1/fs:duration-1/fs;

eeg = sin(2*pi*10*t) + ...
      0.5*sin(2*pi*20*t) + ...
      0.3*sin(2*pi*3*t);

%% PLOT EEG SIGNAL

figure;
plot(t,eeg);
grid on;
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Generated EEG Signal');

%% REMOVE LINEAR TREND

eeg = detrend(eeg);

figure;
plot(t,eeg);
grid on;
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Detrended EEG Signal');

%% POWER SPECTRAL DENSITY

[pxx,f] = pwelch(eeg,[],[],[],fs);

figure;
plot(f,pxx);
grid on;
xlabel('Frequency (Hz)');
ylabel('Power');
title('EEG Power Spectral Density');

%% DEFINE EEG FREQUENCY BANDS

bandNames = {'Delta','Theta','Alpha','Beta','Gamma'};

bandLimits = [0.5 4;
              4 8;
              8 13;
              13 30;
              30 100];

%% CALCULATE ABSOLUTE BAND POWER

bandPower = zeros(1,5);

for i = 1:5
    idx = f >= bandLimits(i,1) & ...
          f < bandLimits(i,2);

    bandPower(i) = trapz(f(idx),pxx(idx));
end

disp('Absolute Band Power:');
disp(bandPower);

%% PLOT ABSOLUTE BAND POWER

figure;
bar(bandPower);
grid on;
set(gca,'XTick',1:5,'XTickLabel',bandNames);
xlabel('EEG Frequency Bands');
ylabel('Power');
title('Absolute EEG Band Power');

%% CALCULATE RELATIVE POWER

totalPower = sum(bandPower);
relativePower = 100 * bandPower / totalPower;

disp('Relative Band Power (%):');
disp(relativePower);

%% PLOT RELATIVE POWER

figure;
pie(relativePower,bandNames);
title('Relative EEG Band Power');
```

## Results

The EEG signal was successfully generated and analysed using MATLAB.

### Absolute Band Power

| Frequency Band | Power |
|---|---:|
| Delta | 0.0450 |
| Theta | 0.0000 |
| Alpha | 0.4999 |
| Beta | 0.1250 |
| Gamma | 0.0000 |

### Relative Band Power

| Frequency Band | Relative Power |
|---|---:|
| Delta | 6.7143% |
| Theta | 0.0070% |
| Alpha | 74.6131% |
| Beta | 18.6635% |
| Gamma | 0.0021% |

**Observation:** The Alpha band showed the highest relative power, contributing approximately 74.61% of the total calculated band power.

*Note: These results are from a synthetic EEG signal. They do not represent actual patient EEG measurements or clinical findings.*

## Conclusion

EEG Frequency Band Analysis was successfully performed using MATLAB. The Power Spectral Density was estimated using Welch's method, and the absolute and relative power of the five major EEG frequency bands were calculated.

The results showed that the Alpha band had the highest power in the generated signal. The experiment helped develop an understanding of EEG signal processing, frequency-domain analysis, and power calculation using MATLAB.

## Key Learnings

- Understanding EEG frequency bands.
- Generating and visualizing signals in MATLAB.
- Applying detrending techniques.
- Estimating PSD using `pwelch()`.
- Calculating band power using `trapz()`.
- Understanding absolute and relative power.
- Visualizing results using bar and pie charts.

---

**Experiment Status:** Completed

**Domain:** Biomedical Signal Processing

**Software:** MATLAB
