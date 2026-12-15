# Experiment 1: ECG Noise Removal and QRS Detection using MATLAB

## 1. Aim
To remove noise from an ECG (Electrocardiogram) signal and detect QRS complexes using MATLAB.

## 2. Objective
- Generate a simulated ECG signal.
- Remove unwanted noise from the ECG signal.
- Apply a band-pass filter.
- Enhance the QRS complexes.
- Detect R-peaks.
- Calculate heart rate using RR intervals.

## 3. Tools Used
- MATLAB
- Signal Processing techniques

## 4. Input Signal
A simulated noisy ECG signal was used.

- Sampling Frequency: 360 Hz
- Duration: 10 seconds
- Total Samples: 3600

**Note:** This experiment uses simulated ECG data, not real patient data.

## 5. Methodology

The following steps were performed:

1. Load the simulated ECG signal.
2. Remove the DC component.
3. Apply a 4th-order Butterworth band-pass filter (5–15 Hz).
4. Differentiate the filtered ECG signal.
5. Square the differentiated signal.
6. Apply moving-window integration (150 ms).
7. Detect QRS complexes using peak detection.
8. Calculate RR intervals and estimate heart rate.

## 6. Results

The MATLAB program successfully detected the QRS complexes.

- Detected QRS complexes: 10
- Mean RR interval: 1.0003 seconds
- Estimated Heart Rate: 59.98 BPM

## 7. Output Figures

The experiment generates four figures:

1. Raw ECG Signal
2. Band-Pass Filtered ECG Signal
3. QRS Enhancement
4. Detected QRS Complexes

## 8. Files Included

- `Create_ECG_Data.m` – Generates simulated ECG data.
- `ecg_sample.mat` – Stores the simulated ECG signal.
- `exp1.m` – Main MATLAB program for noise removal and QRS detection.

## 9. Conclusion

ECG noise removal and QRS detection were successfully implemented using MATLAB. The program detected 10 QRS complexes and estimated a heart rate of approximately 60 BPM.

This experiment provided practical knowledge of ECG signal processing, filtering, peak detection, and heart rate calculation.

---

**Project:** MATLAB Experiments  
**Experiment:** 01  
**Status:** Completed
