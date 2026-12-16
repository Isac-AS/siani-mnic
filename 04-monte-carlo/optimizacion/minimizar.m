clear;
clc;

t = -1:0.01:2;
fx = (t.^4)/4 - (17*t.^3)/36 + (5*t.^2)/24;
plot(t, fx);

% APARTADO A

disp("Apartado A: media 0.5 desviación 1");

[x, y] = dist(0.5, 1, 1e6, false);

disp("X:" + x + " Y: " + y);

disp("-----------------------------------");

% APARTADO B

disp("Apartado B: media 1 desviación 0.5");

[x, y] = dist(1, 0.5, 1e6, false);

disp("X:" + x + " Y: " + y);

disp("-----------------------------------");

% DISTRIBUCIÓN UNIFORME

disp("Apartado C: media 1 desviación 0.5 distribución uniforme");

[x, y] = dist(-0.5, 2, 1e6, true);

disp("X:" + x + " Y: " + y);


function [x, y] = dist(mean, desviation, N, is_uniform)
    f = @(x) (x^4)/4 - (17*x^3)/36 + (5*x^2)/24;

    if is_uniform
        x = mean * ones(N, 1) + desviation * rand(N, 1);
        text = "uniforme";
    else
        x = mean * ones(N, 1) + desviation * randn(N, 1);
        text = "normal";
    end

    i = 1;
    f_i = 0;
    x_i = 0;

    while i < N
        if f(x(i)) < f_i
            f_i = f(x(i));
            x_i = x(i);
        end
        i = i + 1;
    end
    
    figure;
    histogram(x, 100);
    title("Distribución " + text + " con media " + mean + " y desviación " + desviation);

    x = round(x_i, 3);
    y = round(f_i, 3);
end
