# DSP Lab 7: Discrete Fourier Transform

This repository contains the Scilab source code accompanying the Lab 7
report for Digital Signal Processing at Ho Chi Minh City University of
Technology. The exercises cover the DFT, conjugate symmetry, frequency
shifting, circular convolution, and FFT-based linear convolution.

## Authors

| Student | Student ID | Exercises |
|---|---|---|
| Hoàng Phi Long | 2452682 | 2, 4, 6, 8 |
| Trương Lê Vinh | 2453432 | 1, 3, 5, 7 |

## Exercise coverage

| Exercise | Topic | Source code | Repository status |
|---|---|---|---|
| 1 | Two-point and four-point DFTs by hand | Analytical solution in the report | No separate script required |
| 2 | Recover missing DFT samples using conjugate symmetry | [`code/ex2.sce`](code/ex2.sce) | Available |
| 3 | Circular frequency shifting | Analytical solution in the report | No separate script required |
| 4 | Four-point circular convolution and verification | [`code/ex4.sce`](code/ex4.sce) | Available |
| 5 | Twenty-point sinusoid and its DFT coefficients | [`code/Ex5_sinusoid.sce`](code/Ex5_sinusoid.sce) | Available |
| 6 | Direct and FFT-based circular convolution for real and complex inputs | [`code/ex6.sce`](code/ex6.sce) | Available |
| 7 | FFT-based linear convolution compared with `conv` | [`code/fftconv.sci`](code/fftconv.sci), [`code/Ex7.sce`](code/Ex7.sce) | Available |
| 8 | Four convolution methods, padding, aliasing, and arithmetic costs | [`code/ex8.sce`](code/ex8.sce) | Available |

All source files for Exercises 2, 4, 5, 6, 7, and 8 are available. Exercises
1 and 3 are solved analytically in the report.

## Run the code

Clone the repository:

```sh
git clone https://github.com/longquawns/DSP_HK261_CC02_Lab7_2452682.git
```

Open Scilab and set its working directory to the cloned repository root,
which contains `code/` and `figure/`. Use `pwd()` to check the current
directory. Run the desired exercise separately in the Scilab console:

```scilab
exec("code/ex2.sce", -1);
exec("code/ex4.sce", -1);
exec("code/Ex5_sinusoid.sce", -1);
exec("code/ex6.sce", -1);
exec("code/Ex7.sce", -1);
exec("code/ex8.sce", -1);
```

Keep `fftconv.sci` and `Ex7.sce` together in `code/`. The test script
`Ex7.sce` loads the function automatically; it does not need to be executed
separately.

Exercises 2, 4, 6, 7, and 8 print their results and numerical comparison
errors. Exercise 5 plots the sinusoidal sequence. Exercises 5, 6, and 8
save their plots as `figure/Ex5_sinusoid.png`, `figure/ex6_comparison.png`,
and `figure/ex8_comparison.png`, respectively. Run these scripts in the
Scilab graphical interface to view and export the plots.

To document the results, capture each exercise's output directly from the
Scilab console. The generated plots use thicker stems and circular markers
to make the samples and method comparisons easier to read.

## Numerical checks

The scripts compare the calculated results with DFT properties, direct
summation, or Scilab's `conv`, as appropriate. The tolerance is `1e-12` for
Exercises 2, 4, and 6, and `1e-10` for Exercises 7 and 8. Small differences near
machine precision are expected in FFT calculations.

In Exercise 8, the linear convolution requires 251 samples. Method 2 uses
only 246 points, so the final five samples wrap into the beginning through
time-domain aliasing. Methods 3 and 4 recover the linear convolution;
Method 4 retains the first 251 samples of its 256-point result.

In Exercise 8, the operation counts printed for an explicit 251-point DFT
are a reference model. They do not measure the prime-length `fft` routine
and should not be used to rank its actual cost against direct convolution.

## References

Digital Signal Processing Laboratory, *Lab 7*, course handout, HCMUT.

J. G. Proakis and D. G. Manolakis, *Digital Signal Processing: Principles,
Algorithms, and Applications*, 4th edition, Pearson Prentice Hall, 2007,
Chapters 7–8.
