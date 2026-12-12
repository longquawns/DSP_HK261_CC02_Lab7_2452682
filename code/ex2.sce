// Exercise 2: recover the DFT of a real nine-point sequence.
mprintf("\nEXERCISE 2: MISSING DFT SAMPLES\n");
N = 9;
k = 0:N-1;
X = zeros(1,N) + %i*zeros(1,N);
X([1 3 5 7 9]) = [3.1 2.5+4.6*%i -1.7+5.2*%i ...
                   9.3+6.3*%i 5.5-8.0*%i];
for bin = [1 3 5 7]
    X(bin+1) = conj(X(N-bin+1));
end

disp("Complete DFT X(k), k = 0,...,8:",X);
symmetry_error = max(abs(X-conj(X(pmodulo(-k,N)+1))));
x_reconstructed = fft(X,1);
imaginary_error = max(abs(imag(x_reconstructed)));
roundtrip_error = max(abs(fft(x_reconstructed,-1)-X));
tol2 = 1d-12;
mprintf("Tolerance = %.1e\n",tol2);
mprintf("Conjugate-pair error = %.6e\n",symmetry_error);
mprintf("Maximum IDFT imaginary part = %.6e\n",imaginary_error);
mprintf("DFT/IDFT reconstruction error = %.6e\n",roundtrip_error);
if max([symmetry_error imaginary_error roundtrip_error]) > tol2 then
    error("Exercise 2 verification failed.");
end
