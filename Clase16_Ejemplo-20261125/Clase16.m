% Script de Matlab: Espacio de Estados + Control LQR con Integrador
% Estados: x1 = velocidad (omega), x2 = corriente (i)
% Entrada: u = Voltaje (V)
% Salida:  y = Velocidad (omega)

clear all; clc;

%% 1. Definición de Parámetros del Sistema
J = 0.01;   
b = 0.1;    
K = 0.1;   
R = 1;      
L = 0.5;    
%primero separar los valores 
%y despues crear las matrices 

%% 2. Definición de las Matrices de Espacio de Estados
A = [-b/J,  K/J;
     -K/L, -R/L];
B = [0;
     1/L];
C = [1, 0];
D = 0;

%% 3. Diseño del Controlador LQR con Integrador
% El sistema aumentado tiene la forma:
% [x_dot; e_i_dot] = [A 0; -C 0] * [x; e_i] + [B; 0] * u

[n, ~] = size(A); % Número de estados originales
[p, ~] = size(C); % Número de salidas

% Matrices aumentadas
A_hat = [A, zeros(n, p);
        -C, zeros(p, p)];

B_hat = [B; 
         0];

% 4. Definición de matrices de peso LQR (Ajustables)
% Q penaliza el error de los estados y del integrador
% R penaliza el esfuerzo de control (voltaje)
Q = diag([100, 1, 7.5]); % [x1, x2, integral_error]
R_weight = 0.1;

% Cálculo de la ganancia óptima K_total
K_total = lqr(A_hat, B_hat, Q, R_weight);

% Separación de ganancias
Kx = K_total(1:n);      % Ganancias de realimentación de estado (x1, x2)
Ki = -K_total(n+1:end);  % Ganancia del integrador (se suele usar con signo cambiado según el diagrama)

%% 5. Mostrar Resultados
fprintf('--- Ganancias del Controlador LQR ---\n');
fprintf('Kx (Estados [w; i]): [%.4f, %.4f]\n', Kx(1), Kx(2));
fprintf('Ki (Integrador): %.4f\n', Ki);