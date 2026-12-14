%% Funcion de transferencia - Velocidad Angular
%  Motor DC: RE 40, 150 W, 24 V, modelo 148867
% grafica 1: metodo de recta tangente
% grafica 2: modelos identificados
% grafica 3: comparacion de modelos
% grafica 4: modelo teorico del motor dc
dt = 0.0001;
t = 0:dt:0.05;
%%  Funcion de Transferencia del Modelo Teorico
u = ones(1, 1001);
Va = 24;     % Voltaje aplicado
J = 1.38e-5;     % Inercia mecánica
Bm = 1.1147e-6;    % Coeficiente de fricción viscosa
Kt = 0.0302;    % Constante mecánica del motor
Ra = 0.32;     % Resistencia del circuito de armadura
La = 8.23e-5;      % Inductancia del circuito de armadura
Kb = 0.0302;      % Constante de fuerza contraelectromotriz
num = Kt;
den = [(J*La) ((J*Ra)+(La*Bm)) ((Bm*Ra)+(Kt*Kb))];
M = tf(num, den)  
%% Metodo Recta Tangente
pp = pole(M);
y = step(Va*M,t)'*(30/pi);   % Respuesta al escalón
dy = diff(y)/dt;
[m,p] = max(dy);
d2y = diff(dy)/dt;
yi = y(p);
ti = t(p);
L = ti-yi/m     % Tiempo de Retardo
Tao = (y(end)-yi)/m+ti-L    % Constante de tiempo
% Gráfica
figure(1)
plot(t,y,'b',[0 L L+Tao t(end)],[0 0 y(end) y(end)], 'k');
title('Metodo de la Recta Tangente')
xlabel('Tiempo(s)');
ylabel('Velocidad (rpm)');
%legend('Exacta', 'Aproximacion lineal')
grid on
%% Graficas de modelos identificados
figure(2)
%% Modelo Identificado 1 - Recta Tangente
num1 = 794.4;     % Constante de la planta
den1 = [0.006 1];    % Constante de tiempo
M1 = tf(num1,den1,'InputDelay', 1.1503e-4);     % FT planta mas tiempo de retardo
y1 = step(M1,t)'*(30/pi);
subplot(2,2,1);
plot(t, y1, 'black');
title('FOPDT 1: Recta Tangente'); xlabel('Tiempo(s)'); ylabel('Velocidad (rpm)');
grid on
%% Modelo Identificado 2 - Dos puntos, Alfaro
num2 = 794.4;     % Constante de la planta
den2 = [0.00457 1];    % Constante de tiempo
M2 = tf(num2,den2,'InputDelay', 0.000265);     % FT planta mas tiempo de retardo
y2 = step(M2,t)'*(30/pi);
subplot(2,2,2);
plot(t, y2, 'green');
title('FOPDT 2: Dos Puntos, Alfaro'); xlabel('Tiempo(s)'); ylabel('Velocidad (rpm)');
grid on
%% Modelo Identificado 3 - System Identification 
num3 = 794.398;     % Constante de la planta
den3 = [0.0045727 1];    % Constante de tiempo
M3 = tf(num3,den3,'InputDelay', 0.000275);     % FT planta mas tiempo de retardo
y3 = step(M3,t)'*(30/pi);
subplot(2,2,3);
plot(t, y3, 'red');
title('FOPDT 3: System Identification'); xlabel('Tiempo(s)'); ylabel('Velocidad (rpm)');
grid on
%% Modelo Identificado 4 -PID Tuner/Plant Identification 
num4 = 794.45;     % Constante de la planta
den4 = [0.0045916 1];    % Constante de tiempo
M4 = tf(num4,den4,'InputDelay', 0.0002798);     % FT planta mas tiempo de retardo
y4 = step(M4,t)'*(30/pi);
subplot(2,2,4);
plot(t, y4, 'red');
title('FOPDT 3: PID Tuner'); xlabel('Tiempo(s)'); ylabel('Velocidad (rpm)');
grid on
%% Grafica de comparacion de modelos
figure(3)
%plot(t, y, 'blue',t, y1, 'black',t, y2, 'green',t, y3, 'red',t, y4, 'magenta');
%title('Comparación de modelos identificados'); 
plot(t, y, 'blue',t, y4, 'black');
xlabel('Time(s)'); ylabel('Velocity (rpm)');
%legend('Theoretical model', 'Tangent line','Two points, Alfaro', 'System Identification','PID Tuner')
legend('Theoretical model','PID Tuner')
grid on
%% modelo teorico
figure(4)
plot(t, y, 'blue');
%title('Respuesta Transitoria del Modelo Teórico');
xlabel('Tiempo(s)'); ylabel('Velocidad (rpm)');
legend('Modelo Teórico')
grid on