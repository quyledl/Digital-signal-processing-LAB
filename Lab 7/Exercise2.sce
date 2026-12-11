clear;
clc;

N = 9;
X = zeros(1,N);

// Scilab index = DFT index + 1
X(1) = 3.1;
X(3) = 2.5 + 4.6*%i;
X(5) = -1.7 + 5.2*%i;
X(7) = 9.3 + 6.3*%i;
X(9) = 5.5 - 8.0*%i;

// X(k) = conj(X(N-k))
for k = 1:2:7
    X(k+1) = conj(X(N-k+1));
end

disp("Complete X(k), k = 0..8:");
disp(X);

// Verify reconstructed x(n) is real
x = ifft(X);
err = max(abs(imag(x)));

mprintf("Maximum imaginary error = %.3e\n", err);
