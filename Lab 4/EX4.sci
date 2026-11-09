clear;
clc;

// Tao am thanh 440 Hz, dai 2 giay
Fs = 8000;
f0 = 440;
T = 2;

n = 0:(Fs*T - 1);
x = 0.8*sin(2*%pi*f0*n/Fs);

// Ghi file WAV 16 bit vao thu muc hien tai
wavwrite(x, Fs, 16, "audio_original.wav");

// Doc lai file
[s, Fs_read, bits] = wavread("audio_original.wav");

// Giam bien do con mot nua
y = 0.5*s;

// Luu am thanh sau xu ly
wavwrite(y, Fs_read, 16, "audio_quiet.wav");

mprintf("Tan so lay mau: %d Hz\n", Fs_read);
mprintf("So bit moi mau: %d\n", bits);

// Chi ve 10 ms dau de nhin ro song sin
L = round(0.01*Fs_read);
t = (0:L-1)/Fs_read;

scf(4);
clf();

subplot(2,1,1);
plot(t, s(1,1:L));
xtitle("Am thanh ban dau", "t (s)", "Bien do");
xgrid();

subplot(2,1,2);
plot(t, y(1,1:L));
xtitle("Am thanh sau khi giam bien do", "t (s)", "Bien do");
xgrid();

// Bo dau // de nghe tung file
//playsnd(s, Fs_read);
// playsnd(y, Fs_read);
