% BISECTION METHOD

f = @(x) x.*exp(x) - 2;

p0 = 0;
p1 = 1;

FA = f(p0);

i = 0;
N0 = 20;
TOL = 0.0001;

while i <= N0

  p = p0 + (p1 - p0)/2;

  FP = f(p);

  disp(p)

  if FP == 0
    disp("Solution Found")
    disp(p)
    break
  endif

  if (p1 - p0)/2 < TOL
    disp("Solution Found")
    disp(p)
    break
  endif

  i = i + 1;

  if FA * FP > 0
    p0 = p;
    FA = FP;
  else
    p1 = p;
  end

end


%BISECTIOM METHOD END
