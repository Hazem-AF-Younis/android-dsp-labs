clear; clc;


Delta = .01;


[x,h,y]=Lab4_practice(Delta); 


%% Verification of results
figure(1)
plot(Delta*(1:length(x)),x);grid on;
figure(2)
plot(Delta*(1:length(h)),h); grid on;
figure(3)
plot(Delta*(1:length(y)),y); grid on;
