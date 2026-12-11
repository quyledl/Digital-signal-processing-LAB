clear;
clc;

// Function 1: Circular convolution using FFT
function y = cconv_fft7(x,h)
    N = length(x);

    if length(h) <> N then
        error("Input lengths must be equal.");
    end

    x = matrix(x,1,N);
    h = matrix(h,1,N);

    y = ifft(fft(x).*fft(h));
endfunction

// Function 2: Direct circular convolution
function y = cconv_direct7(x,h)
    N = length(x);

    if length(h) <> N then
        error("Input lengths must be equal.");
    end

    x = matrix(x,1,N);
    h = matrix(h,1,N);

    y = zeros(1,N);

    for n = 0:N-1
        for m = 0:N-1
            idx = pmodulo(n-m,N)+1;

            y(n+1) = y(n+1) + ...
                x(m+1)*h(idx);
        end
    end
endfunction

// Test sequences
x = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];

// Calculate outputs
y_fft = cconv_fft7(x,h);
y_direct = cconv_direct7(x,h);

err = max(abs(y_fft-y_direct));

disp("Circular convolution by FFT:");
disp(real(y_fft));

disp("Circular convolution directly:");
disp(y_direct);

mprintf("Maximum error = %.3e\n",err);

// Plot results
f = scf(6);
clf(f);

subplot(2,1,1);
plot2d3(0:length(x)-1,real(y_fft));
xgrid();
title("EX6 - Circular convolution");
xlabel("n");
ylabel("y(n)");

subplot(2,1,2);
plot2d3(0:length(x)-1,abs(y_fft-y_direct));
xgrid();
title("EX6 - Absolute difference");
xlabel("n");
ylabel("Error");

xs2png(f,"Lab7_EX6.png");
disp("Saved Lab7_EX6.png");
