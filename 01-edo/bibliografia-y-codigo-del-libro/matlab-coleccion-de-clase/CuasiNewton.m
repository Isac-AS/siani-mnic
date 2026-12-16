%Metodo CuasiNewton Broyden para un sistema no lineal de 'n' ecuaciones.
clear all

%variables globales que corresponden a las incognitas, se hace de este modo
%por el calculo simbolico del jacobiano.
global x1 x2 x3 x4 x5 x6 x7 x8

%Introduccion y lectura de datos:
fprintf(1,'Este es el metodo CuasiNewton Broyden para un sistema\n no lineal de n ecuaciones (max. 8 ec)\n');
n=input('\nnumero de ecuaciones\n');
%crea vectores simbolicos para las variables (x) y funciones (f):
x=sym('x',[n,1]);
f=sym('f',[n,1]);
%lectura de las ecuaciones del sistema:
for i=1:n
    fprintf(1,'\nEcuacion %d del sistema de la forma f%d(x(1),...,x(n))=0\nEn terminos de x(1),x(2)...x(n), por ejemplo:\n    2*x(1)-x(2)^2+2\n\n',i,i)
    f(i)=symfun(input(''),x);
end
%obtencion del jacobiano:
J=symfun(jacobian([f],[x]),[x])


%Metodo de Newton para la primera aproximacion:

%valores iniciales:
fprintf(1,'\nIntroduzca los valores iniciales en líneas separadas\nTener en cuenta los valores para no hacer singular\nla matriz jacobiana');
for i=1:n
    X(i,1)=input('\n');
end
%funcion para asignar estos valores a las variables simbolicas del
%jacobiano:
asignavalores(X(:,1));
%obtencion de la matriz del sistema, evaluando el jacobiano:
A=eval(J);
%obtencion del lado derecho, evaluando las funciones y cambiandolas de
%signo:
b=-eval(f);
%resolucion del sistema a traves de la inversa:
delta(:,1)=inv(A)*b;
%obtencion del primer punto (notese que los subindices comienzan en 1, por
%lo que el punto 1 sera el correspondiente al indice 2 (ya que se empieza
%por el punto 0)
X(:,2)=X(:,1)+delta(:,1);


%metodo CuasiNewton Broyden:

%asignamos a J1 los valores de la matriz jacobiana evaluada en x(1):
asignavalores(X(:,2));
J1=eval(J);

%para el  contador, tener en cuenta que el primero i=1 equivale al (0) de
%los apuntes, por eso todos estan +1

%el bucle es el correspondiente al algoritmo de los apuntes, respetando la
%nomenclatura.
i=1;
d(:,1)=-delta(:,1);
tol=input('\nTolerancia del metodo\n');
while (sqrt(sum(d(:,i).*d(:,i)))>tol)
    i=i+1;
    clear q
    asignavalores(X(:,i));
    q(:,2)=inv(J1)*eval(f);
    for j=2:i-1
        q(:,j+1)=q(:,j)+ro(j)*(delta(:,j)-r(:,j))*(delta(:,j))'*q(:,j);
    end
    r(:,i)=q(:,i)-d(:,i-1);
    delta(:,i)=-d(:,i-1);
    ro(i)=1/((delta(:,i))'*r(:,i));
    
    d(:,i)=q(:,i)+ro(i)*(delta(:,i)-r(:,i))*(delta(:,i))'*q(:,i);
    
    X(:,i+1)=X(:,i)-d(:,i);
end
fprintf(1,'\nLa solución es:\n');
fprintf(1,'    %d\n',X(:,i));





