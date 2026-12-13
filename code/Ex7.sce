// DSP Lab 7, Exercise 7: linear convolution using the FFT.
clear; clc;

exec(get_absolute_file_path("Ex7.sce")+"fftconv.sci",-1);

// Test 1: sequences of different lengths
x1 = [1 2 3 4 5];
h1 = [1 -1 2];
y1 = fftconv(x1, h1);
c1 = conv(x1, h1);
mprintf("Test 1 (expected 1 1 3 5 7 3 10):\n");
disp(y1);
err1 = max(abs(y1 - c1));

// Test 2: random sequences of different lengths
rand("seed", 0);
x2 = rand(1, 37) - 0.5;
h2 = rand(1, 12) - 0.5;
err2 = max(abs(fftconv(x2, h2) - conv(x2, h2)));

// Test 3: equal lengths
x3 = [2 0 -1 4];
h3 = [1 3 5 -2];
err3 = max(abs(fftconv(x3, h3) - conv(x3, h3)));

mprintf("Max error, test 1: %.3e\n", err1);
mprintf("Max error, test 2: %.3e\n", err2);
mprintf("Max error, test 3: %.3e\n", err3);
if max([err1, err2, err3]) > 1d-10 then
    error("Exercise 7 verification failed.");
end
mprintf("fftconv matches conv in all tests.\n");
