% Original example signal from the CME3207 assignment.
Fs = 1000;
t = 0 : 1/Fs : 1-1/Fs;
x = sin(2*pi*50*t) + 0.5*sin(2*pi*120*t);
[f, X_real, X_imag, X_mag, X_phase] = spec_line(x, Fs);
