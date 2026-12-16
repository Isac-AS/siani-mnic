a = -3; b = 1; n = 100000;
v = a * ones(n, 1) + (b - a) * rand(n, 1);
[min(v), max(v), mean(v)]

hist(v, 20);




