%%%%%%%%%%%%%%%%%%%%%%%%%      TALLER 2      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% --DAVID DUCHE         -- TEORIA DE CONTROL MODERNA

clear; clc; close all;
%% Tarea 2 Parte A 

clear; clc; close all;

num = [3];
den = [1 2 3];
delay = 2;

Gs = tf(num, den, 'InputDelay', delay)
%% Señal aleatoria A

% --- Tiempo de simulación ---
t1 = 0:0.1:30;  % vector de tiempo

% --- Señal de entrada definida por tramos ---
signal1 = zeros(size(t1));  % inicializar

signal1(t1 >= 10 & t1 < 20) = 5;   % de 10 a 20 vale 5
signal1(t1 >= 20) = 10;           % de 20 a 30 vale 10

% --- Simular la respuesta ---
[y, t_out] = lsim(Gs, signal1, t1);


%% Gráfica de la entrada del sistema 1
figure;
plot(t1, signal1, 'k--', 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (s)');
title('Señal de entrada');
ylim([-1 12]);

%% Gráfica de la respuesta del sistema 1
figure;
plot(t1, signal1, 'k--', 'LineWidth', 1.5);
hold on;
plot(t_out, y, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (s)');
ylabel('Salida');
title('Respuesta del sistema');
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Señal aleatoria B

% --- Tiempo de simulación ---
t2 = 0:0.1:40;  % vector de tiempo

% --- Señal de entrada definida por tramos ---
signal2 = zeros(size(t2));  % inicializar de 0 a 10
signal2(t2 >= 10 & t2 < 20) = 5;   % de 10 a 20 vale 5
signal2(t2 >= 20 & t2 < 30) = ...
    linspace(15,25,numel(20:0.1:29.9)); 
                   %numel() = numero de elementos n entre 20 y 30
signal2(t2 >= 30) = 25;  % mayor a 30 vale 5

% --- Simular la respuesta ---
[y2, t_out2] = lsim(Gs, signal2, t2);

%% Gráfica de la entrada del sistema 2
figure;
plot(t2, signal2, 'k--', 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (s)');
title('Señal de entrada');
ylim([-1 30]);

%% Gráfica de la respuesta del sistema 2
figure;
plot(t2, signal2, 'k--', 'LineWidth', 1.5);
hold on;
plot(t_out2, y2, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (s)');
ylabel('Salida');
title('Respuesta del sistema');
