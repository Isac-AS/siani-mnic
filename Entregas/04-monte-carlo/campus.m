% Campus: maximizar x + y con x^4 - 2*x^2 <= y <= 0.

%% Parámetros
n = 200000;
semilla = 42;
rng(semilla, 'twister');

%% Sorteo de puntos válidos
% Para que haya un y posible, x debe estar entre -sqrt(2) y sqrt(2).
x = sqrt(2) * (2 * rand(n, 1) - 1);
% Cada x fija el extremo inferior de y. Se sortea entre ese extremo y 0.
y_min = x.^2 .* (x.^2 - 2);
y = y_min .* rand(n, 1);

%% Máximo observado
% El índice del máximo permite recuperar las coordenadas del mismo punto.
[valor, i] = max(x + y);
fprintf('Campus | Muestras: %d | Semilla: %d\n', n, semilla);
fprintf('x = %.9f, y = %.9f, f = %.9f\n', x(i), y(i), valor);
