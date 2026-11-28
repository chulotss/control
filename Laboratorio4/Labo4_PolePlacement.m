%% ===============================
% LABO 4 - CONTROL DISCRETO POLEPLACEMENT CON ACCION INTEGRAL
% ===============================
clc;
%clear;
close all;

%% ===============================
% DATOS DEL SISTEMA (OBTENIDOS CON EL LABORATORIO 2, 2 O MAS ESTADOS)
% ===============================
load("C:\Users\Froilán Pardo\Documents\Ezequiel\controlPL\control\Laboratorio4\datos85.mat")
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
% SELECCION DE POLOS DESEADOS
% ===============================
% Ejemplo: polos dentro del circulo unitario (-1 a 1)
% (ajustar segun desempeño)

%poles_d = [exp(1.5*eig(A)*Ts); 0.9];  
poles_d = [0.74;0.75; 0.01];  

%% ===============================
% CALCULO DE GANANCIA K
% ===============================
K_aug = place(A_aug, B_aug, poles_d);

% Separar ganancias
Kx = K_aug(1:nx);     % Retroalimentacion de estados
Ki = -K_aug(end);      % Ganancia integral

disp('Ganancia Kx:');
disp(Kx);

disp('Ganancia Ki:');
disp(Ki);
