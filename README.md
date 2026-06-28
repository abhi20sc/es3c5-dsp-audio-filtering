# ES3C5 — Digital Signal Processing Lab (MATLAB)

Solo lab assignment for the ES3C5 (Signal Processing) module at the University of Warwick. Implements audio processing, FIR/IIR filter design, and signal estimation in MATLAB.

---

## Overview

The assignment is structured as three questions, each implemented as a subfunction returning a results structure.

### Q1 — Audio Signal Processing
- Loads a recorded audio signal and adds a **sinusoidal noise component** (310 Hz tone).
- Computes the **FFT** and plots the magnitude spectrum to identify the noise frequency.
- Designs an **FIR filter** (via its impulse response) to remove the noise, then compares noisy vs. filtered spectra.
- Implements an **echo effect** using a delayed, attenuated copy of the signal: `y[n] = x[n] + α·x[n−D]`.

### Q2 — Filter Design
- Determines the required **filter order and normalised cutoff frequency** from a given specification.
- Computes the filter numerator and denominator coefficients.

### Q3 — Estimating an Unknown Signal
- Processes a pressure signal `P` to produce estimated values.

---

## Files

| File | Description |
|------|-------------|
| `dsp_lab.m` | Main script with all three question subfunctions |
| `dsp_lab_Audio.mat` | Input audio data for Q1 |
| `dsp_lab_signals.mat` | Pressure signal data for Q3 |
| `dsp_lab_Answers.mat` | Computed answer structure |

---

## Technologies

- MATLAB — Signal Processing Toolbox
- FFT / spectral analysis, FIR & IIR filter design, time-domain effects

---

## How to Run

1. Open MATLAB with the Signal Processing Toolbox.
2. Ensure the `.mat` data files are in the working directory.
3. Run the main function:
   ```matlab
   Answers = dsp_lab();
   ```
4. The function returns a struct with `Q1`, `Q2`, and `Q3` results and generates the analysis figures.

---

## Module Context

**ES3C5 — Signal Processing**, University of Warwick, Year 3 (2025–26).
