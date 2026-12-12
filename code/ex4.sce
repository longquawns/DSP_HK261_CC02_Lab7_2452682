// Exercise 4: independent circular sum and DFT verification.
mprintf("\nEXERCISE 4: FOUR-POINT CIRCULAR CONVOLUTION\n");
g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];
N = length(g);
y_sum = zeros(1,N);
for n = 0:N-1
    for m = 0:N-1
        y_sum(n+1) = y_sum(n+1) + ...
                     g(m+1)*h(pmodulo(n-m,N)+1);
    end
end
y_fft = fft(fft(g,-1).*fft(h,-1),1);
y_hand = [0 1 0 0];
y_linear = conv(g,h);
y_folded = zeros(1,N);
for n = 0:length(y_linear)-1
    index = pmodulo(n,N)+1;
    y_folded(index) = y_folded(index)+y_linear(n+1);
end

disp("Direct four-point circular convolution:",y_sum);
disp("IDFT of G(k)H(k):",y_fft);
disp("Seven-point linear convolution:",y_linear);
hand_error = max(abs(y_sum-y_hand));
fft_error = max(abs(y_fft-y_hand));
fold_error = max(abs(y_folded-y_hand));
dc_error = abs(sum(y_sum)-sum(g)*sum(h));
tol4 = 1d-12;
mprintf("Tolerance = %.1e\n",tol4);
mprintf("Hand/direct error = %.6e\n",hand_error);
mprintf("Hand/FFT error = %.6e\n",fft_error);
mprintf("Folded-linear error = %.6e\n",fold_error);
mprintf("DC product error = %.6e\n",dc_error);
if max([hand_error fft_error fold_error dc_error]) > tol4 then
    error("Exercise 4 verification failed.");
end
