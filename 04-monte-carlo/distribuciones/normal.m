
% GENERACION NUMEROS ALEATORIOS SIGUIENDO UNA DISTRIBUCION NORMAL O
% GAUSSIANA


media = 1;
sigma=3; % desviacion tipica

x = media + sigma * randn(1,100000);



[min(x), max(x), mean(x)]



hist(x, 1000);




