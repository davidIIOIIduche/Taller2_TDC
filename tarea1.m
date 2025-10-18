%%%%%%%%%%%%%%%%%%%%%%%%%      TALLER 2      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% --DAVID DUCHE         -- TEORIA DE CONTROL MODERNA

clear; clc; close all;
%% Tarea 1 

num=[3];
den=[1 2 3];
delay=2;

Gs=tf(num,den,'InputDelay',delay)

%% Respuesta al impulso

[y1,t1] = impulse(Gs);

%Punto maximo
[maximoy1, idx1] = max(y1);
puntot1 = t1(idx1);

% Ubicacion en t donde responde a la señal de entrada
dy1 = diff(y1);
umbral1 = 0.001 * max(abs(y1));
idx_inicio1 = find(abs(dy1) > umbral1, 1, 'first');
t_inicio1 = t1(idx_inicio1);

% Gráfica de la respuesta al impulso
figure;
plot(t1, y1, 'b', 'LineWidth', 1);
hold on;
plot(puntot1, maximoy1, 'ro', 'MarkerFaceColor', 'r');
grid on;
xlabel('Tiempo (s)');
title('Respuesta al impulso');

% Mostrar resultados
fprintf('\n--- Punto máximo impulso ---\n');
fprintf('El punto máximo del impulso se encuentra en y = %.6f\n', maximoy1);
fprintf('Ocurre en t = %.6f segundos\n', puntot1);
fprintf('El sistema empieza a responder en t = %.6f s\n', t_inicio1);

%% Respuesta al escalón
[y2,t2] = step(Gs);

%Punto maximo
[maximoy2, idx2] = max(y2);
puntot2 = t2(idx2);

% Ubicacion en t donde responde a la señal de entrada
dy2 = diff(y2);
umbral2 = 0.001 * max(abs(y2));
idx_inicio2 = find(abs(dy2) > umbral2, 1, 'first');
t_inicio2 = t2(idx_inicio2);

% Gráfica de la respuesta al escalón
figure;
plot(t2, y2, 'b', 'LineWidth', 1);
hold on;
plot(puntot2, maximoy2, 'ro', 'MarkerFaceColor', 'r');
grid on;
xlabel('Tiempo (s)');
title('Respuesta al escalón');

% Mostrar resultados
fprintf('\n--- Punto máximo escalón ---\n');
fprintf('El punto máximo del escalón se encuentra en y = %.6f\n', maximoy2);
fprintf('Ocurre en t = %.6f segundos\n', puntot2);
fprintf('El sistema empieza a responder en t = %.6f s\n', t_inicio2);