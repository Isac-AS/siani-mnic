
% GENERACION NUMEROS ALEATORIOS SIGUIENDO UNA DISTRIBUCION EXPONENCIAL
% funcion de densidad  f = landa*exp(-landa*x)
% funcion de distribucuion acumulativa F = 1-exp(-landa*x)
% LA MEDIA DE LA DISTRIBUCION EXPONENCIAL ES 1/LANDA  
% y LA VARIANZA = 1/(LANDA^2) , puede consultarse en bibliografias

landa=10;
media = 1/landa;
n = 10000;

% x=0:.001:2;
u =0*ones(n,1)+ 1*rand(n,1);  % valores de u siguiendo una distribucion uniforme en (0,1)

x= (-log(1-u))/landa;
f = landa*exp(-landa*x);

[min(f), max(f), mean(f)]
plot (x,f);

%F = 1-exp(-landa*x);
%plot (x,F);

histogram(x, 100);




