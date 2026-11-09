// ============================================================
// DSP LAB 4 - EXERCISE 6
// LINEAR CONVOLUTION
// ============================================================

clc;
clear;
clf();

// ------------------------------------------------------------
// 1. INPUT SIGNALS
// ------------------------------------------------------------

// x(n) = [1↑, 2, -3, 2, 1]
// h(n) = [1↑, 0, -1]
// ↑ means n = 0

x = [1 2 -3 2 1];
h = [1 0 -1];

Nx = length(x);
Nh = length(h);

// Length of linear convolution
Ny = Nx + Nh - 1;

// Time indices
nx = 0:Nx-1;
nh = 0:Nh-1;
ny = 0:Ny-1;

disp("Input signal x(n):");
disp(x);

disp("Impulse response h(n):");
disp(h);


// ============================================================
// 2. METHOD 1: FOLDING AND SHIFTING
// ============================================================
//
// Linear convolution:
// y(n) = sum x(k)h(n-k)
//
// h(n-k) can be understood as:
// h(k) -> h(-k) -> h(n-k)
//
// Scilab uses index starting from 1,
// while DSP uses n = 0,1,2,...
// Therefore:
// DSP index k corresponds to Scilab index k+1
// ============================================================

y_fold = zeros(1, Ny);

// Show folded h(k)
h_fold = h($:-1:1);

disp("Folded impulse response h(-k):");
disp(h_fold);


// Calculate convolution
for n = 0:Ny-1

    // Initialize y(n)
    sum_value = 0;

    for k = 0:Nx-1

        // index of h(n-k)
        h_index = n - k;

        // h is non-zero only for:
        // 0 <= h_index <= Nh-1
        if (h_index >= 0) & (h_index <= Nh-1) then

            sum_value = sum_value + ...
                        x(k+1) * h(h_index+1);

        end

    end

    y_fold(n+1) = sum_value;

end


disp("========================================");
disp("CONVOLUTION USING FOLDING AND SHIFTING:");
disp(y_fold);


// ============================================================
// 3. DISPLAY y(n) STEP BY STEP
// ============================================================

disp("========================================");
disp("Values of y(n):");

for n = 0:Ny-1

    mprintf("y(%d) = %g\n", n, y_fold(n+1));

end


// ============================================================
// 4. METHOD 2: MATRIX METHOD
// ============================================================
//
// Construct convolution matrix H
//
// For:
// h = [h0 h1 h2]
//
// H has the form:
//
// [h0  0   0   0   0]
// [h1  h0  0   0   0]
// [h2  h1  h0  0   0]
// [0   h2  h1  h0  0]
// [0   0   h2  h1  h0]
// [0   0   0   h2  h1]
// [0   0   0   0   h2]
//
// Then:
// Y = H * X
// ============================================================

H = zeros(Ny, Nx);

for col = 1:Nx

    for row_h = 1:Nh

        row = col + row_h - 1;

        H(row, col) = h(row_h);

    end

end


disp("========================================");
disp("CONVOLUTION MATRIX H:");
disp(H);


// Convert x to column vector
X = x';

// Matrix multiplication
Y_matrix = H * X;

// Convert result back to row vector
y_matrix = Y_matrix';


disp("========================================");
disp("CONVOLUTION USING MATRIX METHOD:");
disp(y_matrix);


// ============================================================
// 5. COMPARE TWO METHODS
// ============================================================

disp("========================================");

if norm(y_fold - y_matrix) < 1d-10 then

    disp("Folding-Shifting and Matrix Method give SAME result.");

else

    disp("ERROR: Two methods give different results.");

end


// ============================================================
// 6. OPTIONAL CHECK USING BUILT-IN convol()
// ============================================================

y_builtin = convol(x, h);

disp("========================================");
disp("CHECK USING SCILAB convol():");
disp(y_builtin);


// ============================================================
// 7. SIGNAL ENERGY
// ============================================================
//
// Energy:
// E = sum |x(n)|^2
// ============================================================

// Energy at each sample
energy_x = abs(x).^2;
energy_y = abs(y_fold).^2;

// Total energy
Ex = sum(energy_x);
Ey = sum(energy_y);


disp("========================================");
disp("ENERGY:");

mprintf("Energy of x(n) = %g\n", Ex);
mprintf("Energy of y(n) = %g\n", Ey);


// ============================================================
// 8. DRAW x(n), y(n), AND ENERGY
// ============================================================

scf(0);
clf();


// ------------------------------------------------------------
// Plot x(n)
// ------------------------------------------------------------

subplot(2,2,1);

plot2d3(nx, x);

xtitle( ...
    "Input signal x(n)", ...
    "n", ...
    "x(n)" ...
);

xgrid();


// ------------------------------------------------------------
// Plot y(n)
// ------------------------------------------------------------

subplot(2,2,2);

plot2d3(ny, y_fold);

xtitle( ...
    "Output signal y(n)", ...
    "n", ...
    "y(n)" ...
);

xgrid();


// ------------------------------------------------------------
// Plot energy samples |x(n)|^2
// ------------------------------------------------------------

subplot(2,2,3);

plot2d3(nx, energy_x);

xtitle( ...
    "Energy samples of x(n)", ...
    "n", ...
    "|x(n)|^2" ...
);

xgrid();


// ------------------------------------------------------------
// Plot energy samples |y(n)|^2
// ------------------------------------------------------------

subplot(2,2,4);

plot2d3(ny, energy_y);

xtitle( ...
    "Energy samples of y(n)", ...
    "n", ...
    "|y(n)|^2" ...
);

xgrid();


// ============================================================
// 9. FINAL RESULTS
// ============================================================

disp("========================================");
disp("FINAL RESULT:");

disp("x(n) = ");
disp(x);

disp("h(n) = ");
disp(h);

disp("y(n) = ");
disp(y_fold);

mprintf("Ex = %g\n", Ex);
mprintf("Ey = %g\n", Ey);

disp("========================================");