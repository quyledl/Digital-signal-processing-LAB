clear;
clc;

x = [1 2 -3 2 1];
h = [1 0 -1 -1 1];

N = length(x);
n = 0:N-1;

// ========================================
// 1. PHUONG PHAP DAO VA DICH VONG
// ========================================

// Dao vong x[k] thanh x[(-k) mod N]
x_fold = zeros(1,N);

for k = 0:N-1
    index = pmodulo(-k,N);
    x_fold(k+1) = x(index+1);
end

y_fold = zeros(1,N);

for i = 0:N-1

    // Dich vong day da dao sang phai i mau
    x_shift = zeros(1,N);

    for k = 0:N-1
        index = pmodulo(k-i,N);
        x_shift(k+1) = x_fold(index+1);
    end

    // Nhan tung cap voi h[k] roi cong
    y_fold(i+1) = sum(h .* x_shift);
end

// ========================================
// 2. PHUONG PHAP MA TRAN
// Bai nay x va h deu co N = 5 mau
// ========================================

X = zeros(N,N);

for i = 0:N-1
    for k = 0:N-1
        index = pmodulo(i-k,N);
        X(i+1,k+1) = x(index+1);
    end
end

y_matrix = (X*h')';

// In ket qua
disp(X, "Ma tran X:");
disp(y_fold, "Ket qua dao va dich vong:");
disp(y_matrix, "Ket qua ma tran:");

err = max(abs(y_fold-y_matrix));
mprintf("Sai lech hai phuong phap: %g\n", err);

// ========================================
// 3. NANG LUONG TRONG MOT CHU KY
// ========================================

ex = abs(x).^2;
ey = abs(y_fold).^2;

Ex = sum(ex);
Ey = sum(ey);

mprintf("Nang luong x trong mot chu ky: %g\n", Ex);
mprintf("Nang luong y trong mot chu ky: %g\n", Ey);

mprintf("Cong suat trung binh x: %g\n", Ex/N);
mprintf("Cong suat trung binh y: %g\n", Ey/N);

// ========================================
// 4. VE TRONG CUNG MOT FIGURE
// ========================================

scf(7);
clf();

subplot(2,2,1);
plot2d3(n,x);
xtitle("x[n] - mot chu ky", "n", "Bien do");
xgrid();

subplot(2,2,2);
plot2d3(n,y_fold);
xtitle("y[n] - mot chu ky", "n", "Bien do");
xgrid();

subplot(2,2,3);
plot2d3(n,ex);
xtitle("|x[n]|^2, tong = 19", "n", "Nang luong mau");
xgrid();

subplot(2,2,4);
plot2d3(n,ey);
xtitle("|y[n]|^2, tong = 50", "n", "Nang luong mau");
xgrid();
