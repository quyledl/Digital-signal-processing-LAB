clear;
clc;

w = linspace(-%pi, %pi, 2001);
X2 = 1 + exp(-%i * w) + exp(-2 * %i * w) + exp(-3 * %i * w);
mag2 = abs(X2);
phase2 = atan(imag(X2), real(X2));
zero_idx = find(mag2 < 1e-8);
phase2(zero_idx) = %nan; 

scf(2);
clf();
subplot(2, 1, 1);
plot(w, mag2);
xgrid();
xtitle("Exercise 3(b) - Magnitude spectrum", "omega (rad/sample)", "|X2(omega)|");

subplot(2, 1, 2);
plot(w, phase2);
xgrid();
xtitle("Exercise 3(b) - Phase spectrum", "omega (rad/sample)", "Phase (rad)");

xs2png(2, "Lab6_EX3b.png");
mprintf("EX3(b): |X2(0)| = %.6f (expected 4)\n", max(mag2));
mprintf("Saved: Lab6_EX3b.png\n");
