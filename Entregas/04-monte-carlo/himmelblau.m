% Ejercicio 1: buscar los cuatro mínimos de Himmelblau en [-5, 5]^2.

%% Parámetros y función objetivo
n = 200000;
semilla = 42;
rng(semilla, 'twister');
f = @(x, y) (x.^2 + y - 11).^2 + (x + y.^2 - 7).^2;
signos = [1 1; -1 1; -1 -1; 1 -1];

%% Búsqueda por cuadrante
fprintf('Himmelblau | Muestras por tanda: %d | Semilla: %d\n', n, semilla);
for k = 1:4
    % Sorteo inicial: los signos fijan los intervalos [-5, 0] o [0, 5].
    a = min(0, 5 * signos(k, :));
    b = max(0, 5 * signos(k, :));
    puntos = a + rand(n, 2) .* (b - a);
    [valor, i] = min(f(puntos(:, 1), puntos(:, 2)));
    mejor = puntos(i, :);

    % Segundo sorteo: se prueba a ±0.1 del mejor punto en cada coordenada,
    % recortando los intervalos para no salir del cuadrante.
    abajo = max(a, mejor - 0.1);
    arriba = min(b, mejor + 0.1);
    puntos = abajo + rand(n, 2) .* (arriba - abajo);
    [nuevo, i] = min(f(puntos(:, 1), puntos(:, 2)));
    if nuevo < valor
        valor = nuevo;
        mejor = puntos(i, :);
    end

    % Se muestra el mejor punto de las dos tandas.
    fprintf('C%d: x = %.9f, y = %.9f, f = %.3e\n', k, mejor(1), mejor(2), valor);
end
