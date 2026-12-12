# DSP Lab 7: Discrete Fourier Transform

Scilab solutions for Exercises 2, 4, 6, and 8.

| File | Exercise |
|---|---|
| `code/ex2.sce` | Recover missing DFT samples using conjugate symmetry. |
| `code/ex4.sce` | Compute and verify four-point circular convolution. |
| `code/ex6.sce` | Compare direct and FFT-based circular convolution for real and complex inputs. |
| `code/ex8.sce` | Compare four convolution methods, padding lengths, and arithmetic costs. |

Open Scilab, change its working directory to this repository, and run an
exercise, for example:

```scilab
exec("code/ex2.sce", -1);
exec("code/ex4.sce", -1);
exec("code/ex6.sce", -1);
exec("code/ex8.sce", -1);
```

Each script prints its results and numerical comparison errors. Exercises 6
and 8 also display plots and save them to `figure/` when graphics are available.

In Exercise 8, the operation counts printed for an explicit 251-point DFT
are a reference model. They do not measure the prime-length `fft` routine
and should not be used to rank its actual cost against direct convolution.
