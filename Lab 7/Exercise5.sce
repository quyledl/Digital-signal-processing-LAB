clear;
clc;

N = 20;
n = 0:N-1;

// Time signal
x = sin(2*%pi*2*n/N);

// DFT
X = fft(x);

magX = abs(X);
phaseX = atan(imag(X),real(X));

// Undefined phase where magnitude is zero
for k = 1:N
    if magX(k) < 1e-8 then
        phaseX(k) = %nan;
    end
end

// Check theoretical DFT
mprintf("X(2)  = %.6f %+.6fi\n", ...
    real(X(3)),imag(X(3)));

mprintf("X(18) = %.6f %+.6fi\n", ...
    real(X(19)),imag(X(19)));

// Plot
f = scf(5);
clf(f);

subplot(3,1,1);
plot2d3(n,x);
xgrid();
title("EX5 - Time signal x(n)");
xlabel("n");
ylabel("x(n)");

subplot(3,1,2);
plot2d3(0:N-1,magX);
xgrid();
title("EX5 - DFT magnitude spectrum");
xlabel("k");
ylabel("|X(k)|");

subplot(3,1,3);
plot2d3(0:N-1,phaseX);
xgrid();
title("EX5 - DFT phase spectrum");
xlabel("k");
ylabel("Phase (rad)");

// Export image
xs2png(f,"Lab7_EX5.png");
disp("Saved Lab7_EX5.png");
