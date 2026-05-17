
pkg load symbolic
syms x

f=x^4-2*x^3+12*x-5;
disp(f)
f1 = diff(f) %First Derivative
%array of coefficients
cArray = [4 -6 0 12];

%determining Roots
r = roots(cArray)

%Roots for function
disp(r)
c =  -1.0786;

f2 = diff(f,2);

z  = double(subs(f2,x,c));
disp(z)




