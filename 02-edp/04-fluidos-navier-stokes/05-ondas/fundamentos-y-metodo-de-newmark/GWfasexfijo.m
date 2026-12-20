
clear all

% Configuración de Parámetros.
Ti=0;                           % Instante inicial [sg].
Tf=7;                           % Instante final [sg].
dt=0.01;                        % Paso entre instantes de tiempo [sg].
t=Ti:dt:Tf-dt;                  % Genera el vector de tiempos.
f=0.5;                            % Frecuencia de señal [Hz].
w=pi;                       % Frecuencia de señal [rad/sg].    
T=1/f;                          % Periodo de señal [sg].
A=10;                           % Amplitud de señal.


x=1;
k=1;

signal=A*sin(k*x-w*t);              % Genera la función sinusoidal.
                       
% Ploteo
figure(1)
plot(t,signal);                 % Ploteo de la señal sinusoidal.
ylabel('F(t)')
xlabel('t [sg]')
title('Dominio del tiempo')


