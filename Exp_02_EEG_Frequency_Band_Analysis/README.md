# Experiment 2: EEG Frequency Band Analysis using MATLAB

## 1. Aim
To analyse an EEG (Electroencephalogram) signal and calculate the power of different frequency bands using MATLAB.

## 2. Objective
- Generate a simulated EEG signal.
- Remove the linear trend from the EEG signal.
- Estimate Power Spectral Density (PSD).
- Identify the five major EEG frequency bands.
- Calculate absolute band power.
- Calculate relative band power.
- Visualize the frequency band power using graphs.

## 3. Tools Used
- MATLAB
- Signal Processing techniques

## 4. Input Signal
A simulated EEG signal was generated using MATLAB by combining different frequency components.

- Sampling Frequency: 256 Hz
- Duration: 10 seconds
- Total Samples: 2560

**Note:** This experiment uses a simulated EEG signal, not real patient data.

## 5. Methodology

The following steps were performed:

1. Generate a simulated EEG signal.
2. Plot the generated EEG signal.
3. Remove the linear trend using `detrend()`.
4. Estimate Power Spectral Density using Welch's method (`pwelch()`).
5. Define the five EEG frequency bands.
6. Calculate absolute band power using `trapz()`.
7. Calculate relative band power as a percentage.
8. Visualize absolute and relative power using bar and pie charts.

## 6. Results

The MATLAB program successfully analysed the EEG signal and calculated the power of all five frequency bands.

**Absolute Band Power:**

| Frequency Band | Power |
|---|---:|
| Delta | 0.0450 |
| Theta | 0.0000 |
| Alpha | 0.4999 |
| Beta | 0.1250 |
| Gamma | 0.0000 |

**Relative Band Power:**

| Frequency Band | Relative Power |
|---|---:|
| Delta | 6.7143% |
| Theta | 0.0070% |
| Alpha | 74.6131% |
| Beta | 18.6635% |
| Gamma | 0.0021% |

**Observation:** The Alpha band showed the highest relative power, contributing approximately 74.61% of the total calculated band power.

## 7. Output Figures

The experiment generates five figures:

1. Generated EEG Signal
2. Detrended EEG Signal
3. EEG Power Spectral Density
4. Absolute EEG Band Power
5. Relative EEG Band Power

## 8. Files Included

- `Experiment_2_EEG_Frequency_Band_Analysis.m` – MATLAB program for EEG frequency band analysis.

## 9. Conclusion

EEG Frequency Band Analysis was successfully implemented using MATLAB. The program estimated Power Spectral Density and calculated the absolute and relative power of five major EEG frequency bands.

The generated signal showed Alpha as the dominant frequency band, with approximately 74.61% relative power.

This experiment provided practical knowledge of EEG signal processing, frequency-domain analysis, Power Spectral Density, and frequency band power calculation.

---

**Project:** MATLAB Experiments  
**Experiment:** 02  
**Status:** Completed
