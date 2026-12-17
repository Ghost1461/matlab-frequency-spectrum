function test_spec_line()
    % Run from the repository root with addpath('tests'); test_spec_line.
    previous = get(0, 'DefaultFigureVisible');
    cleanup = onCleanup(@() set(0, 'DefaultFigureVisible', previous));
    set(0, 'DefaultFigureVisible', 'off');

    Fs = 1000;
    t = (0:Fs-1)/Fs;
    x = sin(2*pi*50*t) + 0.5*sin(2*pi*120*t);
    [f, re, im, mag, phase] = spec_line(x, Fs);
    assert(isequal(size(f), size(mag)));
    assert(f(1) == -500 && f(end) == 499);
    bins = ismember(f, [-120 -50 50 120]);
    assert(max(abs(mag(bins) - [250;500;500;250])) < 1e-8);
    assert(max(mag(~bins)) < 1e-8);
    assert(max(abs(mag - abs(re + 1i*im))) < 1e-8);
    assert(abs(phase(f == 50) + pi/2) < 1e-8);

    [fOdd, ~, ~, magOdd, ~] = spec_line(ones(1,5), 10);
    assert(isequal(fOdd, [-4;-2;0;2;4]));
    assert(max(abs(magOdd - [0;0;5;0;0])) < 1e-8);

    caught = false;
    try
        spec_line([1 2], 0);
    catch
        caught = true;
    end
    assert(caught, 'Expected invalid sampling rate to be rejected');
    disp('All spectrum checks passed.');
end
