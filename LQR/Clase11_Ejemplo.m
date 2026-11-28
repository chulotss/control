%% Ejercicio
clear
clc
%Definimos sistema
A=[0 1;-1 -1];
B=[0 1;1 0];
C=[1 0;0 1];
%matriz d ya no es cero primero verificar para colocar el tamano 
%abajo lo hace automaticamente 
D = zeros(size(C,1), size(B,2));

[n, m] = size(B); % n = 2 estados, m = 2 entradas
p = size(C,1);    % p = 2 salidas

r=[2;5];
%% Matriz N
%Diseño LQR
%Q y R
%diag hace una identidad con los valores que necesitamos enla diagonal

%para optimizar el sistema se aumenta el valor de Q depende de que quiero optimizar si x1 o x2 

%al tener dos estados Q tiene que ser 2x2 
Q=diag([1,10]);
%al tener dos entradas R tiene que ser 2x2
R=diag([1,1]);
%lqr
K=lqr(A,B,Q,R);

%Matriz de precompensacion
N=((C*(-(A-B*K))^-1)*B)^-1;
%Verificar estabilidad eig
Autova=eig(A-B*K);
%Simulink

%% LQR Integral
Aint = [A,           zeros(n, p);
       -C,           zeros(p, p)];

Bint = [B;
        zeros(p, m)];

% Matrices de ponderación para sistema aumentado (4x4 y 2x2)
Qint = eye(n + p); 
Rint = eye(m);

% Cálculo de ganancias LQR Integral
Kint = lqr(Aint, Bint, Qint, Rint);

% Separación de ganancias: u = -K_x*x - K_i*xi
K_x = Kint(:, 1:n);       % Ganancia asociada a los estados
K_i = -Kint(:, n+1:end);   % Ganancia asociada a la acción integral
