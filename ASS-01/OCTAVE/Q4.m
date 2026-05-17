%Newtons METHOD

pkg load symbolic
syms x


f = 8*sin(x) - exp(x);
f1 = diff(f)
x0 = 1.5; %initial Guess
i = 0; %Index
N0 = 20; %Max steps
TOL = 0.0001; %Tolerance




while i <= N0

f2Calc = subs(f1,x,x0);
fCalc = subs(f,x,x0);
d = double(fCalc/f2Calc);
p = x0 - d;
disp (p);

if abs(p-x0) < TOL
  disp ("Solution Found")
  disp(p);
  break
  endif;

i = i+1;
x0 = p;


end;

%Newtons METHOD END






