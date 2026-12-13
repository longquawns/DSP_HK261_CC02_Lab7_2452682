// DSP Lab 7, Exercise 5: sketch of x(n)
clear; clc;

N = 20;
n = 0:N-1;
x = sin(2*%pi*2*n/N);

// Draw each stem as a vertical segment.
// %nan separates the segments so they are not joined.
xs = []; ys = [];
for i = 1:N
    xs = [xs, n(i), n(i), %nan];
    ys = [ys, 0, x(i), %nan];
end

scf(0); clf();
gcf().figure_size = [1100 600];
plot2d(xs, ys, style=2);
stems = gce();
stems.children.thickness = 3;
plot(n,x,"ro");
markers = gce();
markers.children.mark_size_unit = "point";
markers.children.mark_size = 7;
markers.children.thickness = 2;
xlabel("n"); ylabel("x(n)");
title("x(n) = sin(2*pi*2*n/20)");
axes = gca();
axes.font_size = 3;
axes.data_bounds = [-0.5 -1.2; N-0.5 1.2];
axes.x_ticks = tlist(["ticks" "locations" "labels"],n',string(n'));
xgrid(color("lightgray"));

figdir = get_absolute_file_path("Ex5_sinusoid.sce")+"../figure/";
if ~isdir(figdir) then mkdir(figdir); end
xs2png(0,figdir+"Ex5_sinusoid.png");
