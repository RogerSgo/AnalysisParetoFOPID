%% FOPID
clc;clear all;
%% Vector tiempo
dt = 0.001;
t = 0:dt:1.25;
%% Parametros FOPID
kp = 0.00036293;
ki = 0.088681;
lam = 0.50106;
kd = 7.7217e-05;
u = 0.49628;
% Aproximacion entera kp,ki,kd,lam,u
ftcrone = nipid(kp,kd,u,ki,lam,[0.01 1000],2,'crone')
ftmatsuda = nipid(kp,kd,u,ki,lam,[0.01 1000],2,'matsuda')% inicial [0.00001 5] 0.1 10000  [0.01 1000]
ftcarlson = nipid(kp,kd,u,ki,lam,[0.01 1000],2,'carlson')
%% Modelo Motor dc
num = 7586.4;     % Constante de la planta
Va = 24;     % Voltaje de entrada
den = [0.0045916 1];    % Constante de tiempo
P = tf(num,den,'InputDelay', 0.0002798);     % FT planta mas tiempo de retardo
y = step(Va*P,t)';

%plot(t, y, 'r');
%hold on
%grid on

%% lazo cerrado
%C = tf([0.01223 4.712 487.3 7617],[0.008704 2.381 76.24])
%T = feedback(C*P,1);
%y1 = step(T,t)';
%plot(t, y1, 'r');


