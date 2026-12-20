
clear all


Xi=0;
Xf=10;
dx=0.01; % Paso entre instantes de tiempo [sg].
x=Xi:dx:Xf-dx;                  % Genera el vector de espacios.

f=0.5;                            % Frecuencia de señal [Hz].
w=pi;                       % Frecuencia de señal [rad/sg].    
T=1/f;                          % Periodo de señal [sg].
A=10;                           % Amplitud de señal.


t=4;
k=1;

signal=A*sin(k*x-w*t);              % Genera la función sinusoidal.

  
% Ploteo de soluciones
figure(1)
plot(x,signal);                 % Ploteo de la señal sinusoidal.
ylabel('F(x)')
xlabel('x [m]')
title('Dominio del espacio')



