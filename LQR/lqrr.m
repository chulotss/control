clear
clc
A=[0 1; -1 -0.5];
B=[0;1];
C=[1 0];
D=0;
x0=[10;2];
%controlabilidad
cont=ctrb(A,B);
disp(rank(cont));
%poleplacement (usualmente escrito a mano)  
k_pp=place(A,B,[-4,-5]);
disp(k_pp);
%Q y R
%disenar Q y R para 3 casos 
Q1=eye(2);
R1=1;
Q2=10*eye(2);
R2=1;
Q3=eye(2);
R3=10;
%LQR 
sys=ss(A,B,C,D);
[K_lqr1]=lqr(sys,Q1,R1)
[K_lqr2]=lqr(sys,Q2,R2)
[K_lqr3]=lqr(sys,Q3,R3)

%diag sirve para crear una diagonal con los valores que queremos
Q4=diag([1000 1]);
R4=0.001;

[K_lqr4]=lqr(sys,Q4,R4)


%{
 Q grande control agresivo 
  R grande respuesta muy lenta 
 mala escala entre estados 

Q defiene la impeoracnia de reducir e el error 
R 

%}

