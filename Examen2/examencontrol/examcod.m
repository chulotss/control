A1=[0 1;3 -2];
B1=[1;-6];
C1=[1 0];
D=0;
Kpole=place(A1,B1,[-3 -3.0001]);
N=(C1*((-(A1-(B1*Kpole)))^-1)*B1+D)^-1;
%K[4,1.3333]
%% 
M=2;
b=0.5;
A2=[0 1 0 0; 0 -b/M 0 0; 0 0 0 1; 0 0 0 -b/M];
B2=[0 0; 1/M 0; 0 0; 0 1/M];
C2=[1 0 0 0; 0 0 1 0];
D2=0;
Q=diag([100,1,100,1]); %sobrepasamos los limites de entrada en un sistema
%real se quemaria pero se llega a la estabilizacion en 4 seg
R=diag([1,1]);
%Q=diag([1,1,1,1]);
%R=diag([100,100]); % para reducir el esfuerzo de entrada se modifica 
% la matriz R pero se deja de lado la estabilidad
Klqr=lqr(A2,B2,Q,R);
x0=[10 2 20 5];
%% 
% nivel de agua 5 valvula 50 medium  tiene que irse llenando pero no es una
% urgencia
% nivel de agua 30 valvula 20 sale como que esta en low y esta bien no esta
% ni muy lleno pero tampovo vacio
% nivel de agua 80 valvula -67.3 son correspóndientes si ya hay 80 litros
% sobre oasa el tanque por ende debe purgarse
%% 
%entrada 5.5 salida -4.29
%el fuzzy concuerda con el simulink a entrada de un valor 5 se obtiene un
%valor al rededor de 5.065 mismos datos que se registran en simulink con la
%planta
%% 
A3=[-0.25 0.15 0; 0 0 1; 0.4 0 0.3];
B3=[0.08 0 0; 0 0.2 0; 0.01 0.3 0.6];
C3=[1 0 0; 0 1 0; 0 0 1];
D=0;
w=0.008;
v=0.04;
Q1=100*diag([1,100,1]);
R1=diag([0.1,0.1,0.1]);
x0=[0.8;-1.8;1.2];
Klqg=lqe(A3,B3,C3,Q1,R1);
Qk=diag([0.008,0.008,0.008]);
Rk=diag([0.04,0.04,0.04]);
%talvez Q sea un poco grande pero se logra estabilizar
% no muestra aparentes diferencias a simple vista
%el ruido desestabiliza la señal pero el controlador busca llegar al set
%point a pesar del ruido añadido
