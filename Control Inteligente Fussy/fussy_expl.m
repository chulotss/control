%{
se desea mantener la teperatura de una habitacino en un valor deseado 
el sistema ccuenta con un calefactor que permite regular la potencia de
calentamiento. 
la variable de entrada del controlador sera el error porcentual (entre -15%
a 15%) 
e=((T_ref-T)/T_ref)*100%
la salida del controlador sera la potencia dle calefactor en porcentaje 
potencia = entre 0% a 100%
el controlador debe decidir la accion en funcion del estado termico actual
%}
