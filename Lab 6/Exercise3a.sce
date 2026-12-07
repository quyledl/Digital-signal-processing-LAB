clear;
clc;

w = linspace(-%pi, %pi, 2001);
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag1 = abs(X1);
phase1 = atan(imag(X1), real(X1));  // phase in radians, [-pi,pi]

scf(1);
clf();
subplot(2, 1, 1);
plot(w, mag1);
xgrid();
xtitle("Exercise 3(a) - Magnitude spectrum", "omega (rad/sample)", "|X1(omega)|");

subplot(2, 1, 2);
plot(w, phase1);
xgrid();
xtitle("Exercise 3(a) - Phase spectrum", "omega (rad/sample)", "Phase (rad)");

xs2png(1, "Lab6_EX3a.png");
mprintf("EX3(a): |X1(0)| = %.6f (expected 1.111111)\n", max(mag1));
mprintf("Saved: Lab6_EX3a.png\n");
