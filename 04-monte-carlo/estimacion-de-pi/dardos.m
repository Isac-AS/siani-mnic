% RENOMBAR FICHERO QUE NO CONTENGA ESPACIOs NI NUMERO INICIAL

%  Monte Carlo computacion de pi. SIMULANDO "TIRAR DARDOS"

n = input(' Enter n: ');

% about n= 10000000 
count = 0;



for i=1:n,
  x = 2*rand-1;  y = 2*rand-1;
  if x^2 + y^2 <= 1,  count = count + 1;  end;
end;

pi_approx = 4*(count/n),

fprintf (' \n',pi_approx)

err = pi - pi_approx,


