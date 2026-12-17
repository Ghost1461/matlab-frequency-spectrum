# MATLAB Frequency Spectrum Analyzer

A small educational digital signal processing project for CME3207 at
Dokuz Eylül University. The MATLAB function `spec_line` calculates and
visualizes the centered, double-sided frequency spectrum of a sampled
real-valued signal.

## Features

- Time-domain plot in its own figure.
- Fast Fourier Transform (FFT) and centered frequency bins using `fftshift`.
- Four frequency-domain plots: real part, imaginary part, raw magnitude and
  phase (radians).
- Frequency axis in Hz for even and odd sample counts.
- Input validation for finite, real-valued vectors and positive sampling rates.

## Example

The original assignment example combines a 50 Hz sine wave and a 120 Hz
sine wave with half its amplitude. The sampling rate is 1,000 Hz and the
signal contains 1,000 samples.

```matlab
Fs = 1000;
t = 0 : 1/Fs : 1-1/Fs;
x = sin(2*pi*50*t) + 0.5*sin(2*pi*120*t);
[f, X_real, X_imag, X_mag, X_phase] = spec_line(x, Fs);
```

### Time-domain signal

![Original example signal in the time domain](figures/time-domain.jpg)

### Frequency-domain analysis

![Original real, imaginary, magnitude and phase spectrum plots](figures/spectrum.jpg)

The screenshots above are the original assignment results.

The expected unnormalized, two-sided FFT magnitude peaks are:

| Frequency (Hz) | FFT magnitude |
| ---: | ---: |
| -120 | 250 |
| -50 | 500 |
| 50 | 500 |
| 120 | 250 |

The frequency resolution is Fs/N = 1 Hz. The FFT magnitudes are **not**
normalized signal amplitudes; dividing by N gives the corresponding
two-sided normalized magnitudes. Phase at bins whose magnitude is essentially
zero is not meaningful and may reflect numerical round-off.

## Getting Started

Open MATLAB in the repository root and run:

```matlab
demo_spectrum
```

Or call the function directly with a signal vector and sampling frequency:

```matlab
[f, re, im, mag, phase] = spec_line(x, Fs);
```

The function returns column vectors with one value per frequency bin. It uses
base MATLAB functionality and does not require specialized toolboxes.

## Verification

The original demonstration was documented in the submitted report and
screenshots. An independent NumPy FFT calculation additionally confirmed
the four peak magnitudes and the frequency-bin convention for an odd-length
signal.

A MATLAB regression check is included for running locally:

```matlab
addpath('tests')
test_spec_line
```

It checks the example frequencies, the odd-length frequency grid, magnitude
and phase consistency, and rejection of a zero sampling frequency. MATLAB
was not available in the portfolio preparation environment, so this revised
MATLAB test has not been executed there.

## Repository Structure

```text
matlab-frequency-spectrum/
├── spec_line.m
├── demo_spectrum.m
├── figures/
│   ├── time-domain.jpg
│   └── spectrum.jpg
├── tests/test_spec_line.m
├── .gitignore
└── README.md
```