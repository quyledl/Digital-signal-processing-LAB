clear;
clc;

N = 5;
n = 0:N-1;

X = [5 6 1 2 9];

// Reconstruct time signal
x = ifft(X);

W5 = exp(-%i*2*%pi/N);

// g(n) = W5^(-2n) * x(n)
g = x .* (W5.^(-2*n));

G = fft(g);

G_expected = [2 9 5 6 1];

disp("Calculated G(k):");
disp(G);

disp("Expected G(k):");
disp(G_expected);

err = max(abs(G-G_expected));
mprintf("Maximum error = %.3e\n",err);
