clear all;
clc;
close all;

Nc=8; %8th order IIR
f=[0 0.2 0.4 0.41 1]; %frequency band definition
m=[0 1 1 0 0]; %gain definition

[B,A]=yulewalk(Nc,f,m); %coefficient computation
[h,w]=freqz(B,A); %graph filter response
figure;
plot(f,m,w/pi,abs(h),'--');
legend('Ideal','yulewalk Designed')

sos=tf2sos(B,A);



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
Yx=filter(B,A,x);
%FROM HANDOUT
Y = abs(fft(Yx));
L = length(Y);
Y = Y(1:L/2+1);
fs = Fs*(0:L/2)/L;
figure;
plot(fs,Y);
title('Direct Form Filter');

Z=x;
for i=1:size(sos);
    Z=filter(sos(i,1:3),sos(i,4:6),Z);
end



%FROM HANDOUT--getting freq content of sampled signal
Y = abs(fft(Z));
L = length(Y);
Y = Y(1:L/2+1);
fs = Fs*(0:L/2)/L;
figure;
plot(fs,Y);
title('sos Form Filter');