clear;
clc;

w = linspace(-%pi, %pi, 2001);
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;
magY = abs(Y);
phaseY = atan(imag(Y), real(Y));
zero_idx = find(magY < 1e-8);
phaseY(zero_idx) = %nan;

scf(3);
clf();
subplot(2, 1, 1);
plot(w, magY);
xgrid();
xtitle("Exercise 5 - Output magnitude spectrum", "omega (rad/sample)", "|Y(omega)|");

subplot(2, 1, 2);
plot(w, phaseY);
xgrid();
xtitle("Exercise 5 - Output phase spectrum", "omega (rad/sample)", "Phase (rad)");

xs2png(3, "Lab6_EX5.png");
mprintf("EX5: |Y(0)| = %.6f (expected 4)\n", max(magY));
mprintf("Saved: Lab6_EX5.png\n");
