%SECANT METHOD

f=@(x)x*e^x - 2; %Function

p0 = 0; %initial Guess
p1 = 1; %inital Guess

q0 = f(p0);
q1 = f(p1);

i = 0; %Index

N0 = 20; %Max steps

TOL = 0.0001; %Tolerance


while i <= N0

  p = p1-q1*(p1-p0)/(q1-q0);
  disp (p)
  if abs(p-p1) < TOL
    disp ("Solution Found")
    disp (p);
    break
  endif

  i = i+1;
  p0=p1;
  q0=q1;
  p1=p;;
  q1=f(p);

end;

%SECANT METHOD END

%/////////////////////////////

%BISECTIOM METHOD


%BISECTIOM METHOD END
