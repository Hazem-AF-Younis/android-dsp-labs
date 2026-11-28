function [xa, xd, xd1, x_recon, fn, m] = Lab3_problem(A, b, f, fs, q)

theta = b*pi/180;
dt=.0001;
dn=1/fs;
fn=f/fs;

t1=0:dt:0.1; %
t2=0.1:dt:0.2;

n1=0:dn:0.1;
n2=0.1:dn:0.2;

x1=A*t1;
x2=A*(-t2+.2);
xa=x1+x2;

x1d=A*n1;
x2d=A*(-n2+.2);
xd=x1d+x2d;
m=dn/dt;

%Quantization
xd1=A/q*round(xd/A*q);

%Reconstruct
x_recon=interp1(1:length(xd1),xd1,1:1/m:length(xd1));
