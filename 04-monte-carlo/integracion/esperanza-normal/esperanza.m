% calcula mediante metodo de Monte Carlo en medias la integral entre
% -infinito  a infinito de (x+x^2)f(x)dx siendo f distribucion de
% probabilidad normal de media 1 y desviacion tipica 2

media = 1; desvtipica = 2; n = 1000000;

x = media * ones(n, 1) + desvtipica * randn(n, 1);
z=sum(x.*x+x);
X=(z)/n
p = rand(n,1);
y=4*sum(sqrt(1-p.*p));  % CALCULO DEL NUMERO PI HACIENDO INTEGRAL DOBLE PROBABILISTICA
Y=(y)/n;  % CALCULO DEL NUMERO PI HACIENDO INTEGRAL PROBABILISTICA
fprintf X;
[min(x), max(x), mean(x)]
[min(z), max(z), mean(z)]

hist(x, 100);






