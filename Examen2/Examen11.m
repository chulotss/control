%% Ej 1 
%{
k=[-4 -1.333]
Ec Caracteristica:
s^2+s(2-6k2+k1)+(-3-4k1+3k2)
%}
%% Ej 2 
A2=[0 1; 
    3 -2];
B2=[1;-6];
C2=[1 0];
D2=[0];
k1=[-4 -1.333];
P2=[-2;-4];
L = place(A2.', C2.', P2.').'
Aobs = A2 - L*C2
N=(C2*(-(A2-(B2*k1)))^-1*(B2+D2))^-1
%{
L=[4;3]
Desempeño: 
respecto al desempeño del sistema vemos que el sistema tiene un desempeno
bastante bueno, estabilizando en menos de 4 segundos si bien tiene un undershoot, este no es casi relevante ya que no pas siquiera el -1  y
tampoco error estacionario, controla bastante bien y se mantiene en su
valor a lo largo de la simulacion 
Desempeno del observador:
vemos en la grafica dentro del osciloscopio que el valor se estabiliza en
1 es decir que son casi iguales por no decir iguales si tiene un sobre
impulso al principio tanto positivo como negativo pero esto se debe a que
el observador necesita un pequeno tiempo para empezar a estimar los valores
del sistema y darnos los estados por lo cual el controlador y el observador
son bastante optimos
%}
%% Ej 2
M=2;
b=0.5;
A3=[0 1 0 0;
    0 -b/M 0 0;
    0 0 0 1;
    0 0 0 -b/M];
B3=[0 0;
    1/M 0;
    0 0;
    0 1/M];
C3=[1 0 0 0;
    0 0 1 0];
D3=[0 0;
   0 0];
x0=[10;2;20;5];
%{
A3 =

         0    1.0000         0         0
         0   -0.2500         0         0
         0         0         0    1.0000
         0         0         0   -0.2500


B3 =

         0         0
    0.5000         0
         0         0
         0    0.5000

%}
%Q=diag([100 1 100 1]); en este caso ponemos los vaores de 100 y 100 para
%darle prioridad a x1 y x3, tambien vemos que con estos dos valores el
%sistema estabiliza en menos de 4s 
%R=1;
Q=diag([0.1 0.1 0.1 0.1]);
R=1;
%{
En este caso se opto por tomar valors menor de 
Q aunque se podia hacer tambien aumentando los valores de R, respodiendo a
la pregunta se debe aumentar R o reducir Q que tiene el mismo efecgto que
aumentar R, al ver los valores aplicados vemos que se mantiene en un rango
menor y que el sistema es no sufre tanto al recibir la entrada e intentar
controlarla 
%}
k2=lqr(A3,B3,Q,R);
%% Ej 1 
%{
k=[-4 -1.333]
Ec Caracteristica:
s^2+s(2-6k2+k1)+(-3-4k1+3k2)
%}
