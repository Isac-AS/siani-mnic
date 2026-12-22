% Ejercicio 2: maximizar xyz sobre la esfera unidad con x, y, z >= 0.

%% Parámetros
n = 200000;
semilla = 42;
rng(semilla, 'twister');

%% Sorteo de puntos válidos
% El valor absoluto lleva las ternas al octante positivo.
puntos = abs(randn(n, 3));
r = sqrt(sum(puntos.^2, 2));
% Dividir por la longitud da radio 1. Se omiten los vectores nulos.
validos = r > 0;
puntos = puntos(validos, :) ./ r(validos);

%% Máximo observado y residuo de la igualdad
[valor, i] = max(prod(puntos, 2));
p = puntos(i, :);
residuo = abs(sum(p.^2) - 1);
fprintf('Esfera | Muestras: %d | Semilla: %d\n', n, semilla);
fprintf('x = %.9f, y = %.9f, z = %.9f\n', p(1), p(2), p(3));
fprintf('f = %.9f, residuo de la igualdad = %.2e\n', valor, residuo);
