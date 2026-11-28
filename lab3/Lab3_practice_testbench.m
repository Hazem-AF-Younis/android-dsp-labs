clc;
clear;

A=200;
b=0;
f=10;
fs=2000;
q=8;
[xa, xd, xd1, x_recon, fn, m] = Lab3_practice (A, b, f, fs, q);
t=linspace(0,0.2,length(xa));
%%Verification of Results
subplot(2,2,1)
plot(t,xa);grid on;
title('Original Analog Signal')
subplot(2,2,2)
stem(xd);grid on;
title('Discrete Signal (after Sampling)')
subplot(2,2,3);
stem(xd1);grid on;
title('Discrete Signal (after Quantization)')
subplot(2,2,4);
plot(t,x_recon);grid on;
title('Reconstructed Signal')