%Derivative

pkg load symbolic
syms x

s1 = 2*x^3 - 24*x^2 + 90*x + 7;
s2 = diff(s1);

disp(s2)
c = [6 -48 90]
roots(c)

% Critical Point are x=5 and x = 3
% s'(x) = (x-3)(x-5)










