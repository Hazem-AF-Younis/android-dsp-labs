function [xa, xd, xd1, x_recon, fn, m] = Lab3_problem(A, b, f, fs, q)

theta = b*pi/180;
dt=.0001;
dn=1/fs;
fn=f/fs;
t=0:dt:0.2; %

xa=A*exp(-10*t).*sin(2*pi*f*t);
n=0:dn:0.2;

xd=A*exp(-10*n).*sin(2*pi*f*n);
m=dn/dt;

%Quantization
xd1=A/q*round(xd/A*q);

%Reconstruct
x_recon=interp1(1:length(xd1),xd1,1:1/m:length(xd1));
