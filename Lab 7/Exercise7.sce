clear;
clc;

// Function: Linear convolution using FFT
function y = lconv_fft7(x,h)

    nx = length(x);
    nh = length(h);

    x = matrix(x,1,nx);
    h = matrix(h,1,nh);

    // Required linear convolution length
    L = nx + nh - 1;

    // Find FFT length: smallest power of 2 >= L
    Nfft = 1;

    while Nfft < L
        Nfft = 2*Nfft;
    end

    // Zero padding
    xp = [x zeros(1,Nfft-nx)];
    hp = [h zeros(1,Nfft-nh)];

    // Frequency domain multiplication
    X = fft(xp);
    H = fft(hp);
    Y = X .* H;

    // Inverse FFT
    yp = ifft(Y);

    // Keep only the required samples
    y = yp(1:L);
endfunction

// Test with different input lengths
x = [1 2 3 4];
h = [2 -1 0 1 3];

y_fft = lconv_fft7(x,h);
y_ref = conv(x,h);

err = max(abs(y_fft-y_ref));

disp("Linear convolution by FFT:");
disp(real(y_fft));

disp("Linear convolution by conv():");
disp(y_ref);

mprintf("Maximum error = %.3e\n",err);

// Plot
f = scf(7);
clf(f);

subplot(2,1,1);
plot2d3(0:length(y_ref)-1,real(y_fft));
xgrid();
title("EX7 - Linear convolution");
xlabel("n");
ylabel("y(n)");

subplot(2,1,2);
plot2d3(0:length(y_ref)-1,abs(y_fft-y_ref));
xgrid();
title("EX7 - Error compared with conv()");
xlabel("n");
ylabel("Error");

xs2png(f,"Lab7_EX7.png");
disp("Saved Lab7_EX7.png");
