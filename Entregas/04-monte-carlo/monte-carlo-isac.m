% Optimización por Monte Carlo. Uso: octave -qf monte-carlo-isac.m 200000 42
argumentos = argv();
if isempty(argumentos)
    n = 200000;
    semilla = 42;
elseif numel(argumentos) == 2
    n = str2double(argumentos{1});
    semilla = str2double(argumentos{2});
else
    error('Indique el número de muestras y la semilla.');
end
if ~isreal(n) || ~isfinite(n) || n < 1 || n ~= fix(n)
    error('El número de muestras debe ser un entero positivo.');
end
if ~isreal(semilla) || ~isfinite(semilla) || semilla < 0 || ...
        semilla > 2^32 - 1 || semilla ~= fix(semilla)
    error('La semilla debe ser un entero entre 0 y 2^32 - 1.');
end
rng(semilla, 'twister');  % Fija la secuencia para repetir el experimento.
fprintf('Muestras por sorteo: %d | Semilla: %d\n\n', n, semilla);

% Campus: cada x determina el intervalo factible [limite_y, 0].
x = sqrt(2) * (2 * rand(n, 1) - 1);
limite_y = x.^2 .* (x.^2 - 2);
y = limite_y .* rand(n, 1);
[max_campus, i] = max(x + y);
punto_campus = [x(i), y(i)];
fprintf('Campus: maximizar x + y\n');
fprintf('  x = %.9f, y = %.9f, f = %.9f\n\n', punto_campus, max_campus);

% Himmelblau: se conserva un mínimo independiente en cada cuadrante.
f = @(p) (p(:,1).^2 + p(:,2) - 11).^2 + (p(:,1) + p(:,2).^2 - 7).^2;
signos = [1 1; -1 1; -1 -1; 1 -1];
minimos = zeros(4, 3);
for k = 1:4
    inferior = min(0, 5 * signos(k,:));
    superior = max(0, 5 * signos(k,:));
    puntos = inferior + rand(n, 2) .* (superior - inferior);
    [minimo, i] = min(f(puntos));
    mejor = puntos(i,:);

    % Se hace un segundo sorteo cerca del mejor punto, sin salir del cuadrante.
    a = max(inferior, mejor - 0.1);
    b = min(superior, mejor + 0.1);
    puntos = a + rand(n, 2) .* (b - a);
    [candidato, i] = min(f(puntos));
    if candidato < minimo
        minimo = candidato;
        mejor = puntos(i,:);
    end
    minimos(k,:) = [mejor, minimo];
end
fprintf('Ejercicio 1: minimizar la funcion de Himmelblau\n');
for k = 1:4
    fprintf('  C%d: x = %.9f, y = %.9f, f = %.3e\n', k, minimos(k,:));
end

% Esfera: se hacen no negativas las coordenadas y se divide por la longitud.
direcciones = abs(randn(n, 3));
longitudes = sqrt(sum(direcciones.^2, 2));
no_nulas = longitudes > 0;
puntos = direcciones(no_nulas,:) ./ longitudes(no_nulas);
[max_esfera, i] = max(prod(puntos, 2));
punto_esfera = puntos(i,:);
error_esfera = abs(sum(punto_esfera.^2) - 1);
fprintf('\nEjercicio 2: maximizar xyz sobre la esfera\n');
fprintf('  x = %.9f, y = %.9f, z = %.9f\n', punto_esfera);
fprintf('  f = %.9f, error de la igualdad = %.2e\n', max_esfera, error_esfera);
