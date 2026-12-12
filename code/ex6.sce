// Exercise 6: equal-length circular convolution, including complex data.
mprintf("\nEXERCISE 6: CIRCULAR CONVOLUTION PROPERTY\n");
function y = circconv_direct(x,h)
    if isempty(x) | isempty(h) then
        error("Inputs must be nonempty vectors.");
    end
    if min(size(x)) <> 1 | min(size(h)) <> 1 then
        error("Inputs must be vectors.");
    end
    if size(x,"*") <> size(h,"*") then
        error("Circular convolution requires equal input lengths.");
    end
    x = matrix(x,1,-1);
    h = matrix(h,1,-1);
    N = length(x);
    y = zeros(1,N);
    for n = 0:N-1
        for m = 0:N-1
            y(n+1) = y(n+1)+x(m+1)*h(pmodulo(n-m,N)+1);
        end
    end
endfunction

function y = circconv_fft(x,h)
    if isempty(x) | isempty(h) then
        error("Inputs must be nonempty vectors.");
    end
    if min(size(x)) <> 1 | min(size(h)) <> 1 then
        error("Inputs must be vectors.");
    end
    if size(x,"*") <> size(h,"*") then
        error("Circular convolution requires equal input lengths.");
    end
    x = matrix(x,1,-1);
    h = matrix(h,1,-1);
    y = fft(fft(x,-1).*fft(h,-1),1);
endfunction

// Case A: the four-point sequences of Exercise 4.
xA = [1 2 1 -1]; hA = [0 1/3 -1/3 1/3];
// Case B: five samples; no power-of-two restriction is needed.
xB = [2 -1 0 3 1]; hB = [1 0 -2 1 -1];
// Case C: complex data, with a column vector as the first input.
xC = [1+%i; 2; -%i; -1]; hC = [2 -%i 1+%i 0];
inputs_x = list(xA,xB,xC);
inputs_h = list(hA,hB,hC);
direct_results = list(); fft_results = list();
ex6_errors = zeros(1,3);
tol6 = 1d-12;
case_labels = ["A" "B" "C"];
mprintf("Tolerance = %.1e\n",tol6);
for test = 1:3
    yd = circconv_direct(inputs_x(test),inputs_h(test));
    yf = circconv_fft(inputs_x(test),inputs_h(test));
    direct_results(test) = yd; fft_results(test) = yf;
    ex6_errors(test) = max(abs(yd-yf));
    mprintf("\nCase %s\n",case_labels(test));
    disp("Direct circular convolution:",yd);
    disp("FFT circular convolution:",yf);
    mprintf("Maximum absolute difference = %.6e\n",ex6_errors(test));
    if ex6_errors(test) > tol6 then
        error("Exercise 6: the two functions disagree.");
    end
end
if max(abs(direct_results(1)-[0 1 0 0])) > tol6 then
    error("Exercise 6: case A disagrees with the hand result.");
end
if max(abs(circconv_direct(2,3)-6)) > tol6 | ...
   max(abs(circconv_fft(2,3)-6)) > tol6 then
    error("Exercise 6: the one-sample case failed.");
end
if max(abs(circconv_fft(xB,[1 0 0 0 0])-xB)) > tol6 then
    error("Exercise 6: the circular identity test failed.");
end

// Plot the direct sum as stems and the FFT output as open circles.
if getscilabmode() <> "NWNI" then
    scf(6); clf();
    gcf().figure_size = [1200 820];
    for panel = 1:4
        if panel <= 2 then
            case_no = panel;
            yd = real(direct_results(case_no));
            yf = real(fft_results(case_no));
            panel_title = "Case "+case_labels(case_no)+": real output";
        else
            if panel == 3 then
                yd = real(direct_results(3)); yf = real(fft_results(3));
                panel_title = "Case C: real part";
            else
                yd = imag(direct_results(3)); yf = imag(fft_results(3));
                panel_title = "Case C: imaginary part";
            end
        end
        subplot(2,2,panel);
        nn = 0:length(yd)-1;
        plot2d3(nn,yd,style=2);
        stems = gce();
        stems.children.thickness = 3;
        plot(nn,yf,"ro");
        markers = gce();
        markers.children.mark_size_unit = "point";
        markers.children.mark_size = 7;
        markers.children.thickness = 2;
        axes = gca();
        axes.font_size = 3;
        margin = 0.15*max([1 max(yd)-min(yd)]);
        axes.data_bounds = [-0.3 min(yd)-margin; ...
                            length(yd)-0.7 max(yd)+2*margin];
        axes.x_ticks = tlist(["ticks" "locations" "labels"], ...
                             nn',string(nn'));
        xtitle(panel_title,"n","Amplitude");
        axes.title.font_size = 4;
        axes.x_label.font_size = 3;
        axes.y_label.font_size = 3;
        plot_legend = legend(["Direct sum";"FFT"],"in_upper_right");
        plot_legend.font_size = 2;
        xgrid(color("lightgray"));
    end
    figdir = get_absolute_file_path("ex6.sce")+"../figure/";
    xs2png(6,figdir+"ex6_comparison.png");
end
