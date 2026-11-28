  function [x, h, con] = Lab4_practice(Delta)


%x - (a vector) signal x(t)
%h - (a vector) signal h(t)
%con - (a vector) convolution of x(t) and h(t)
%Delta - (a number) time interval to generate time at which samples
 t = 0:Delta:10;
 
 x = exp(-2*t);
 
 % Generating the impulse response
 h1 = zeros(1,round(1/Delta));
 h2 = ones(1,round(2/Delta));
 h3 = zeros(1,round(7/Delta));
 h=[h1 h2 h3];
 
 %Obtaining the output using convolution
 con = Delta * conv(x,h);
