%Mullers Methode
f = @(x) x.^4 - 2*x.^3 - 5*x.^2 + 12*x - 5;

x0 = 2;
x1 = 3;
x2 = 1;

TOL = 0.0001;
n0 = 10;

h1 = x1 - x0;
h2 = x2 - x1;
s1 = (f(x1)-f(x0))/h1;
s2 = (f(x2)-f(x1))/h2;
d = (s2 - s1)/(h2+h1);
i = 0;

while i <= n0
  b = s2 + h2*d;
  D = (b^2 - 4*f(x2)*d)^(1/2);

  if abs(b - D) < abs(b + D)
    E = b + D;
  else
    E = b - D;
  endif

  h = -2*f(x2)/E;
  p = x2 + h;
  p = real(p);

  if abs(h) < TOL
    disp(p);
    break;
  endif

  x0 = x1;
  x1 = x2;
  x2 = p;
  h1 = x1 - x0;
  h2 = x2 - x1;
  s1 = (f(x1) - f(x0))/h1;
  s2 = (f(x2) - f(x1))/h2;
  d = (s2 - s1)/(h2 + h1);
  i = i + 1;
endwhile
