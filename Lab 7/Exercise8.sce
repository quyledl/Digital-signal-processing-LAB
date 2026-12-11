clear;
clc;

// Given data
x = rand(1,126);
g = rand(1,126);

L = length(x)+length(g)-1;

// METHOD 1
Y1 = conv(x,g);

// METHOD 2
X2 = fft([x zeros(1,120)]);
G2 = fft([g zeros(1,120)]);
Y2 = ifft(X2.*G2);

// METHOD 3
X3 = fft([x zeros(1,125)]);
G3 = fft([g zeros(1,125)]);
Y3 = ifft(X3.*G3);

// METHOD 4
X4 = fft([x zeros(1,130)]);
G4 = fft([g zeros(1,130)]);
Y4 = ifft(X4.*G4);

// Remove extra padding in Method 4
Y4 = Y4(1:L);

// Fold reference output into 246 samples
// to verify circular aliasing of Method 2
Y1_fold = zeros(1,246);

for n = 0:L-1
    p = pmodulo(n,246)+1;

    Y1_fold(p) = Y1_fold(p)+Y1(n+1);
end

mprintf("Required output length = %d\n",L);

mprintf("Method 1 length = %d\n",length(Y1));
mprintf("Method 2 length = %d\n",length(Y2));
mprintf("Method 3 length = %d\n",length(Y3));
mprintf("Method 4 length = %d\n",length(Y4));

err3 = max(abs(Y3-Y1));
err4 = max(abs(Y4-Y1));

alias_error = max(abs(Y2-Y1_fold));

mprintf("Method 3 error = %.3e\n",err3);
mprintf("Method 4 error = %.3e\n",err4);
mprintf("Method 2 folded-output error = %.3e\n",alias_error);

// Plot
f = scf(8);
clf(f);

subplot(2,1,1);
plot(0:L-1,Y1);
xgrid();
title("EX8 - Correct linear convolution");
xlabel("n");
ylabel("y(n)");

subplot(2,1,2);
plot(0:245,real(Y2)-Y1(1:246));
xgrid();
title("EX8 - Method 2 aliasing error");
xlabel("n");
ylabel("Difference");

xs2png(f,"Lab7_EX8.png");
disp("Saved Lab7_EX8.png");
