function [x,h,y] = Lab2_practice(delta)

dt= 0:delta:10-delta;

x=exp(-2*dt);

h=[];

for n=1 : length(dt)
    if dt(n) <= 1
        h= [h 0];
    elseif dt(n) <=3
        h=[h 1];
    else
        h=[h 0];
    end
end

y=x.*h;