function y = fftconv(x, h)
    x = x(:).';                 // force row vectors
    h = h(:).';
    N1 = length(x);
    N2 = length(h);
    L = N1 + N2 - 1;            // length of the linear convolution
    X = fft([x, zeros(1, L - N1)]);   // zero-padding to length L
    H = fft([h, zeros(1, L - N2)]);
    y = ifft(X .* H);           // circular convolution of length L
    if isreal(x) & isreal(h) then
        y = real(y);            // remove round-off imaginary part
    end
endfunction
