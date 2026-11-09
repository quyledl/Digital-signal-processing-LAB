
clear;
clc;

// Tao anh xam 256 x 256, nen muc xam 60
I = uint8(60*ones(256,256));

// Hinh vuong 128 x 128, muc xam 120
I(65:192,65:192) = uint8(120);

// Tinh histogram
H = zeros(256,1);

for k = 0:255
    H(k+1) = sum(bool2s(I == uint8(k)));
end

// Tao cua so do thi
scf(5);
clf();

// Tao bang mau xam thu cong
g = (0:255)' / 255;
f = gcf();
f.color_map = [g g g];

// Hien thi anh xam
subplot(1,2,1);
Matplot(double(I)+1);
xtitle("Anh xam dau vao");

// Hien thi histogram
subplot(1,2,2);
plot(0:255, H');
xtitle("Histogram", "Muc xam", "So pixel");
xgrid();

// In ket qua
mprintf("So pixel muc 60: %g\n", H(61));
mprintf("So pixel muc 120: %g\n", H(121));
mprintf("Tong so pixel: %g\n", sum(H));
