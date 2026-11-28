%% ===============================
% LABO 4 - CONTROL DISCRETO LQR CON ACCION INTEGRAL
% ===============================
clc;
%clear;
close all;

%% ===============================
% DATOS DEL SISTEMA (OBTENIDOS CON EL LABORATORIO 2, 2 O MAS ESTADOS)
% ===============================
load("C:\Users\UCB\Desktop\Clases\2026\II_2026\Labo\Labo3\Motor_SS2.mat")
Ad = sysd.A;   % Matriz A 
Bd = sysd.B;   % Matriz B 
Cd = sysd.C;   % Matriz C
Dd = sysd.D;   % Matriz D
Ts = sysd.Ts;     % Tiempo de muestreo

%% ===============================
% AUMENTO CON ACCION INTEGRAL
% ===============================
% x_i(k+1) = x_i(k) + (r - y)
% Sistema aumentado

nx = size(Ad,1);

A_aug = [Ad          zeros(nx,1);
        -Cd          1        ];

B_aug = [Bd;
         0 ];

%% ===============================
% VERIFICAR CONTROLABILIDAD
% ===============================
Co = ctrb(A_aug, B_aug);
if rank(Co) ~= size(A_aug,1)
    error('El sistema aumentado NO es controlable');
else
    disp('Sistema aumentado controlable');
end

%% ===============================
% SELECCION DE MATRICES Q Y R
% ===============================
% Ejemplo:
% (ajustar para desempeño deseado)

Q=diag([1 1 1]);
%Q=eye(size(A_aug,1));
R=1;

%% ===============================
% CALCULO DE GANANCIA K
% ===============================
K_aug = dlqr(A_aug, B_aug, Q, R);

% Separar ganancias
Kx = K_aug(1:nx);     % Retroalimentacion de estados
Ki = -K_aug(end);      % Ganancia integral

disp('Ganancia Kx:');
disp(Kx);

disp('Ganancia Ki:');
disp(Ki);
