function [xa, xd, xd1, x_recon, fn, m] = Lab3_practice (A, b, f, fs, q)

theta = b*pi/180;
dt=.0001;
dn=1/fs;
fn=f/fs;
t=0:dt:0.2; %

xa=A*cos(2*pi*f*t +theta);
n=0:dn:0.2;

xd=A*cos(2*pi*f*n + theta);
m=dn/dt;

%Quantization
xd1=A/q*round(xd/A*q);

%Reconstruct
x_recon=interp1(1:length(xd1),xd1,1:1/m:length(xd1));


xd1 %quantized signal
x_recon  %recontructed signal
fn   %digital freq
m   %ratio between cont time & steps
