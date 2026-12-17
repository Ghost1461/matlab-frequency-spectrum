function [f, X_real, X_imag, X_mag, X_phase] = spec_line(x, Fs)
% spec_line  Computes and plots the frequency spectrum of a signal.
% 
%   [f, X_real, X_imag, X_mag, X_phase] = spec_line(x, Fs)
%
%   Inputs:
%       x  - finite real-valued input signal (row or column vector)
%       Fs - sampling frequency in Hz
%
%   Outputs:
%       f        - frequency axis (Hz) for double-sided spectrum
%       X_real   - real part of the spectrum
%       X_imag   - imaginary part of the spectrum
%       X_mag    - double-sided magnitude spectrum
%       X_phase  - phase spectrum (radians)
%
%   The function:
%       1) Plots the original signal in a SEPARATE figure.
%       2) Plots a 2x2 figure with:
%           a) Real part of spectrum
%           b) Imaginary part of spectrum
%           c) Double-sided magnitude spectrum
%           d) Phase spectrum

    % --- Basic checks ---
    if nargin < 2
        error('Usage: spec_line(x, Fs). You must provide signal x and sampling frequency Fs.');
    end

    validateattributes(x, {'numeric'}, {'vector', 'nonempty', 'real', 'finite'}, mfilename, 'x', 1);
    validateattributes(Fs, {'numeric'}, {'scalar', 'real', 'finite', 'positive'}, mfilename, 'Fs', 2);
    Fs = double(Fs);

    % Make sure x is a column vector (just for consistency)
    x = double(x(:));
    N = length(x);

    % --- Time axis for original signal plot ---
    t = (0:N-1) / Fs;

    % --- Plot original signal in a separate figure ---
    figure;
    plot(t, x, 'LineWidth', 1.2);
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('Original Signal x(t)');

    % --- Compute FFT ---
    X = fft(x);            % N-point FFT
    X_shifted = fftshift(X);  % Shift zero-frequency component to center

    % --- Frequency axis (double-sided) ---
    % Match fftshift bin ordering for both even and odd signal lengths.
    f = (-floor(N/2) : ceil(N/2)-1).' * (Fs / N);

    % --- Components of the spectrum ---
    X_real  = real(X_shifted);
    X_imag  = imag(X_shifted);
    X_mag   = abs(X_shifted);   % unnormalized double-sided FFT magnitude
    X_phase = angle(X_shifted); % phase in radians

    % --- Plot the 2x2 spectrum figure ---
    figure;

    % 1) Real part
    subplot(2,2,1);
    plot(f, X_real, 'LineWidth', 1.2);
    grid on;
    xlabel('Frequency (Hz)');
    ylabel('Real\{X(f)\}');
    title('Real Part of Spectrum');

    % 2) Imaginary part
    subplot(2,2,2);
    plot(f, X_imag, 'LineWidth', 1.2);
    grid on;
    xlabel('Frequency (Hz)');
    ylabel('Imag\{X(f)\}');
    title('Imaginary Part of Spectrum');

    % 3) Magnitude (double-sided)
    subplot(2,2,3);
    plot(f, X_mag, 'LineWidth', 1.2);
    grid on;
    xlabel('Frequency (Hz)');
    ylabel('|X(f)|');
    title('Double-Sided Magnitude Spectrum');

    % 4) Phase
    subplot(2,2,4);
    plot(f, X_phase, 'LineWidth', 1.2);
    grid on;
    xlabel('Frequency (Hz)');
    ylabel('Phase (rad)');
    title('Phase Spectrum');

end
