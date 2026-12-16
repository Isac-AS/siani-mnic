
% GENERACION NUMEROS ALEATORIOS SIGUIENDO UNA DISTRIBUCION WEIBULL
% funcion de densidad  f = landa*exp(-landa*x)


new=1;
beta=5;
dbeta=1/beta;
a=new,b=beta,c=dbeta;

n = 10000;

% x=0:.001:2;
u = rand(n,1);  % valores de u siguiendo una distribucion uniforme en (0,1)

x= a*((-log(u)).^c);
f = b.*(x.^(b-1)).*(a.^(-b)).*exp(-(x/a).^b);

[min(f), max(f), mean(f)]
plot (x,f);

%F = 1-exp(-landa*x);
%plot (x,F);

% hist(x, 100);




