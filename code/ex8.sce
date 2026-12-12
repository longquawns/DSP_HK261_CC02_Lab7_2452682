// Exercise 8: retain every method's result for the SAME input data.
mprintf("\nEXERCISE 8: FOUR CONVOLUTION METHODS\n");
rand("uniform");
rand("seed",2452682);
x = rand(1,126);
g = rand(1,126);
L = length(x)+length(g)-1;
y1 = conv(x,g);
y2 = fft(fft([x zeros(1,120)],-1).* ...
         fft([g zeros(1,120)],-1),1);
y3 = fft(fft([x zeros(1,125)],-1).* ...
         fft([g zeros(1,125)],-1),1);
y4 = fft(fft([x zeros(1,130)],-1).* ...
         fft([g zeros(1,130)],-1),1);

// Predict the aliased result by folding the linear result modulo 246.
N2 = length(y2);
folded_reference = zeros(1,N2);
for n = 0:L-1
    index = pmodulo(n,N2)+1;
    folded_reference(index) = folded_reference(index)+y1(n+1);
end
alias_difference = max(abs(y2-y1(1:N2)));
fold_prediction_error = max(abs(y2-folded_reference));
error3 = max(abs(y3-y1));
error4 = max(abs(y4(1:L)-y1));
tail4 = max(abs(y4(L+1:$)));
tol8 = 1d-10;
mprintf("Tolerance = %.1e\n",tol8);
mprintf("Lengths: M1=%d, M2=%d, M3=%d, M4=%d\n", ...
        length(y1),length(y2),length(y3),length(y4));
mprintf("Method 2 difference from first 246 linear samples = %.6e\n", ...
        alias_difference);
mprintf("Method 2 error against the folding prediction = %.6e\n", ...
        fold_prediction_error);
mprintf("Method 3 error against conv = %.6e\n",error3);
mprintf("Method 4 error after trimming = %.6e\n",error4);
mprintf("Method 4 last five samples: max magnitude = %.6e\n",tail4);
if max([fold_prediction_error error3 error4 tail4]) > tol8 then
    error("Exercise 8: an expected convolution identity failed.");
end
if alias_difference <= tol8 then
    error("Exercise 8: the chosen inputs did not demonstrate aliasing.");
end

// Reference counts, not measurements of the FFT implementation.
// Method 1 model: direct real convolution; Method 4 model: radix-2 FFTs.
// count_M3/count_A3 assume explicit DIRECT DFT sums at N=251.
// The printed M3 line is only this reference, not the cost of fft at N=251.
// Do not use that reference to rank Method 3 against direct convolution.
count_M1 = 126^2; count_A1 = count_M1-L;
count_M3 = 3*251^2+251; count_A3 = 3*251*(251-1);
count_M4 = 3*(256/2)*log2(256)+256;
count_A4 = 3*256*log2(256);
mprintf("Nominal (multiplications, additions), excluding IDFT scaling:\n");
mprintf("M1: (%d, %d) real operations\n",count_M1,count_A1);
mprintf("M3: (%d, %d) complex operations, direct-DFT assumption\n", ...
        count_M3,count_A3);
mprintf("M4: (%d, %d) complex operations, radix-2 model\n", ...
        count_M4,count_A4);

if getscilabmode() <> "NWNI" then
    scf(8); clf();
    gcf().figure_size = [1200 820];
    subplot(2,1,1);
    plot(0:L-1,real(y1),"b-");
    curve = gce(); curve.children.thickness = 2;
    plot(0:L-1,real(y3),"r.");
    curve = gce();
    curve.children.mark_size_unit = "point";
    curve.children.mark_size = 3;
    plot(0:L-1,real(y4(1:L)),"g--");
    curve = gce(); curve.children.thickness = 2;
    axes = gca(); axes.font_size = 3;
    xtitle("Correct methods: common 251-sample output","n","Amplitude");
    legend(["Method 1: conv";"Method 3: N=251"; ...
            "Method 4: N=256, trimmed"],"in_upper_right");
    axes.title.font_size = 4;
    xgrid(color("lightgray"));
    subplot(2,1,2);
    plot2d3(0:9,real(y2(1:10)-y1(1:10)),style=2);
    stems = gce(); stems.children.thickness = 3;
    plot(0:4,real(y1(247:251)),"ro");
    markers = gce();
    markers.children.mark_size_unit = "point";
    markers.children.mark_size = 7;
    markers.children.thickness = 2;
    axes = gca();
    axes.font_size = 3;
    axes.data_bounds = [-0.3 -0.05; 9.3 1.15*alias_difference];
    axes.x_ticks = tlist(["ticks" "locations" "labels"], ...
                         (0:9)',string((0:9)'));
    xtitle("Method 2: tail samples wrap into n=0,...,4", ...
           "n","Aliasing contribution");
    axes.title.font_size = 4;
    legend(["Method 2 minus linear result";"Linear tail n=246,...,250"], ...
           "in_upper_right");
    xgrid(color("lightgray"));
    figdir = get_absolute_file_path("ex8.sce")+"../figure/";
    xs2png(8,figdir+"ex8_comparison.png");
end
