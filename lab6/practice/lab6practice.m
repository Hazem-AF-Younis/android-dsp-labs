clear all;
clc;
close all;

Nc=8; %8th order IIR
f=[0 0.32 0.33 0.66 0.67 1]; %frequency band definition
m=[0 0 1 1 0 0]; %gain definition

[B,A]=yulewalk(Nc,f,m); %coefficient computation
[h,w]=freqz(B,A); %graph filter response
figure;
plot(f,m,w/pi,abs(h),'--');
legend('Ideal','yulewalk Designed')

%test signal parameters
Fs=8000;
Ts=1/Fs;
Ns=128;
t=[0:Ts:Ts*(Ns-1)];

%generate test signal to verify filter
f1 = 750;
f2 = 2000;
f3 = 3000;
x = 1/3*sin(2*pi*f1*t) + 1/3*sin(2*pi*f2*t) + 1/3*sin(2*pi*f3*t);

Y = abs(fft(x));
L = length(Y);
Y = Y(1:L/2+1);
fs = Fs*(0:L/2)/L;
figure;
plot(fs,Y);
title('Original Signal');
%filter the signal
y=filter(B,A,x);

%FROM HANDOUT
Y = abs(fft(y));
L = length(Y);
Y = Y(1:L/2+1);
fs = Fs*(0:L/2)/L;
figure;
plot(fs,Y);
title('Direct Form Filtered Signal');