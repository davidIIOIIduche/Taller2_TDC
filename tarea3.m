%%%%%%%%%%%%%%%%%%%%%%%%%      TALLER 2      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% --DAVID DUCHE         -- TEORIA DE CONTROL MODERNA

clear; clc; close all;
%% Tarea 3 
num = [3];
den = [1 2 3];
delay = 2;

Gs = tf(num, den, 'InputDelay', delay)
%% Señal aleatoria A Generado por CHATGPT

% Definir el vector de tiempo
t = 0:0.01:40;   % resolución de 0.01 s
signal = zeros(size(t));

% ----- 0 a 10: Escalón unitario -----
signal(t >= 0 & t < 10) = 1;

% ----- 10 a 20: Rampa ascendente -----
t_rampa = t(t >= 10 & t < 20);
signal(t >= 10 & t < 20) = t_rampa - 10;  % inicia desde 0 en t=10

% ----- 20 a 30: Sinusoide -----
t_sin = t(t >= 20 & t < 30);
signal(t >= 20 & t < 30) = sin(2*pi*1*(t_sin - 20)); % 1 Hz

% ----- 30 a 40: Rampa descendente -----
t_desc = t(t >= 30 & t <= 40);
signal(t >= 30 & t <= 40) = 10 - (t_desc - 30); % inicia en 10 y baja a 0

% ----- Gráfica -----
figure;
plot(t, signal, 'LineWidth', 1.8);
grid on;
xlabel('Tiempo [s]');
ylabel('Amplitud');
title('Señal compuesta: escalón, rampa ascendente, sinusoide y rampa descendente');
xlim([0 40]);

% Marcar secciones
hold on;
xline(10, '--k', 'Inicio rampa ascendente');
xline(20, '--k', 'Inicio sinusoide');
xline(30, '--k', 'Inicio rampa descendente');


%% Segunda parte
% --- Simular la respuesta ---
[y1, t_out1] = lsim(Gs, signal, t);

%% Gráfica de la respuesta del sistema 2
hold on;
plot(t_out1, y1, 'r', 'LineWidth', 1.5);
grid on;
legend('Señal total', 'Ubicaciones de cambio', 'Respuesta del sistema' ,'Location','best');

