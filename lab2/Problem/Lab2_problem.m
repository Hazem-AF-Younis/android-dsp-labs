function [x1,x2] = Lab2_problem(a,f,dt)

t=0:dt:8;
x1=a*sin(2*pi*f.*t);
x_shift=a*sin(2*pi*f.*(t-.1));
x2=x1 .* x_shift;

