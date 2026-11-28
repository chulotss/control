
%% Ejercicio 1 
%{
Ejercicion 1
por liapunov el sistema es asintoticamente estable ya que todos los valores
de p son positivos 
Sistema de Ecuaciones: 
Ec_1= -2*P11-4*P12=-1
Ec_2= 2*P11-6*P22=-1
Ec_3= P11-4*P12-2*P22=0 
%}
p=[0.45 0.025; 0.025 0.175];
eig(p);
A1=[-1 1; -2 -3];
%{
El polinomio linealizado es: 
lambda^2+4*lambda*5=0}
%}
syms lambda;
lam=[lambda+1 1;-2 lambda+3];
pol=det(lam);
disp(pol);
disp(double(solve(pol==0,lambda)));
%los eigenvalores obtenidos son: -2.0000 - 1.0000i, -2.0000 + 1.0000i
%Al ser la parte real negativa confirmamos que el sistema es estable 

%% Ejercicio 2
A2=[-2 1;0 -4];
B2=[1;1];
C2=[1 0];
D2=[0];
Obs=[C2;C2*A2]
rank(Obs)
%L: [6;3], %PolObs: s^2 + (6 + L1)*s + (8+4L1 + L2)
%discretizacion 
Tss=0.1;
Ad2=(eye(2)-(Tss*A2))^-1;
Bd2=Ad2*(Tss*B2);
Cd2=C2;
Dd2=D2;
ssd2=ss(Ad2,Bd2,Cd2,Dd2,Tss);
ssc2=ss(A2,B2,C2,D2);
step(ssc2,10);
hold on;
step(ssd2,10);
stepinfo(ssc2)
stepinfo(ssd2)
l2=[6;3];
eig(A2-l2*C2)
%{
se puede observar ante el escalon que el sistema continuo tiene un menor
tiempo de establecimiento que el sistema discreto tiene uno mas alto el 
discreto es mas conservador que el continuo gracias al tipo de discretizacion 

PID-Simulink 
P	5.9998
I	12.1536
D	-0.087341
con los valores de pid para el controlador tenemos un timepo de
establecimiento de 1 seconds
un tiempo de rizo de 0.2 segundos y un sobreimpulso de 7.3% o 1.07
VER SIMULINK
%}


%% Ejercicio 3
load iddata2; Y=z2.y;U=z2.u; Ts=z2.Ts;
ss3=ss(tf1);
disp(ss3);
 %{
A = 
           x1      x2
   x1  -3.475  -5.628
   x2       4       0
 
  B = 
       u1
   x1   8
   x2   0
 
  C = 
           x1      x2
   y1  -1.503   5.214
 
  D = 
       u1
   y1   0
 %}
ss3d=c2d(ss3,Ts,'tustin');
%{
se discretizo la planta por medio del comando c2d con el metodo de tustin
PID Discreto
P	0.022045
I	0.045823
D	-0.044961

PID Continuo 
P	0.021135
I	0.053211
D	-0.038058



Comparacion de datos 
PID Discreto 
Rise time	0.6 seconds
Settling time	3.7 seconds
Overshoot	4.84 %
Peak	1.05

PID Continuo 
Rise time	6.5 seconds
Settling time	13.3 seconds
Overshoot	0 %
Peak	1
en este caso comparando tanto el controlador discreto como continuo tenemos
que el continuo tiene un tiempo de establecimiento de 2.69s vs los 1.8s
del discreto  siendo el discreto mas rapido en este caso el error estacionario es de 0  
%}
Obs=[ss3.C;ss3.C*ss3.A];
disp(Obs);
disp(rank(Obs));
disp(det(Obs));
%al tener un rango nxn igual al numero de estados y tener un determinante
%diferente de 0 verificamos que es observable 
disp('Observador')
syms l1 l2

r = -(5.63 + 5.214*l1)*(-4-1.503*l2);

r = expand(r);
r = vpa(r, 4);
rr=((5.214*l2+3.48+1.503*l1)/1.503);
rr=expand(rr);
rr=vpa(rr,4);
disp(rr);

disp(r)
l=[-0.9512;1.93]
eig(ss3.A-l*ss3.C)


%% Ejercicio 4
A4=[0 1; -6 -1.2];
B4=[0;2];
C4=[1 0];
D4=[0];
x0=[0.2 0];
x00=[0 0];
polos=[-5,-8];
kp=3;
kd=0.6;
%