
clear;
load("C:\Users\Froilán Pardo\Documents\Ezequiel\controlPL\control\Laboratorio4\Labo4_Parte1_Datos.mat")
%% sistema grado 1
%p=-5
kpp_1=place(A1,B1,[-5]);
%disp('K pole placement: ', num2str(kpp_1));
sys1=ss(A1,B1,C1,D1);
Q1=eye(1);
R1=1;
klqr_1=lqr(sys1,Q1,R1);
disp(klqr_1);
disp(['K lqr: ', num2str(klqr_1)]);

%% sistema grado 2
%p=-5
kpp_2=place(A2,B2,[-5, -2]);
%disp('K pole placement: ', num2str(kpp_1));
sys2=ss(A2,B2,C2,D2);
Q2=eye(2);
R2=1;
klqr_2=lqr(sys2,Q2,R2);
disp(klqr_2);
disp(['K lqr2: ', num2str(klqr_2)]);

%% sistema grado 3
%p=-5 -20 -10
kpp_3=place(A3,B3,[-5, -2,-4]);
%disp('K pole placement: ', num2str(kpp_1));
sys3=ss(A3,B3,C3,D3);
Q3=10*eye(3);
R3=1;
klqr_3=lqr(sys3,Q3,R3);
disp(klqr_3);
disp(['K lqr3: ', num2str(klqr_3)]);

%% sistema grado 5
%p=
kpp_5=place(A5,B5,[-5, -3,-2,-6,-8]);
%disp('K pole placement: ', num2str(kpp_1));
sys5=ss(A5,B5,C5,D5);
Q5=eye(5);
R5=1;
klqr_5=lqr(sys5,Q5,R5);
disp(kpp_5);
disp(klqr_5);

%% sistema grado 10
%p=
kpp_10=place(A10,B10,[-5, -2,-4,-10,-15,-11,-7,-3,-8,-14]);
%disp('K pole placement: ', num2str(kpp_1));
sys10=ss(A10,B10,C10,D10);
Q10=eye(10);
R10=1;
klqr_10=lqr(sys10,Q10,R10);
disp(klqr_10);
disp(['K lqr10: ', num2str(klqr_10)]);