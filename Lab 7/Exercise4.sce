clear;
clc;

g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];

N = 4;
y_direct = zeros(1,N);

// Circular convolution by formula
for n = 0:N-1
    for m = 0:N-1
        idx = pmodulo(n-m,N)+1;
        y_direct(n+1) = y_direct(n+1) + ...
            g(m+1)*h(idx);
    end
end

// Circular convolution by FFT
y_fft = ifft(fft(g).*fft(h));

disp("Direct convolution:");
disp(y_direct);

disp("FFT convolution:");
disp(real(y_fft));

err = max(abs(y_direct-y_fft));
mprintf("Maximum error = %.3e\n",err);
