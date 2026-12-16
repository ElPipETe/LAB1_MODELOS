% Pregunta2.m - Estanques clarificadores
clear; clc; close all;

% 1. Parámetros físicos del sistema
A1 = 2.0; A2 = 1.0;
R12 = 2.0; Rs1 = 2.0; Rs2 = 2.0;

% 2. Matrices del modelo en espacio de estados
A = [ -(1/Rs1 + 1/R12)/A1,  1/(A1*R12);
    1/(A2*R12),     	-(1/Rs2 + 1/R12)/A2 ];
B = [ 1/A1; 0 ];
C = eye(2);
D = zeros(2, 1);

sys = ss(A, B, C, D);
t = (0:0.01:25)';
x0 = [0; 0];

% 3. Simulaciones temporales (escalón, impulso y régimen variable)
[y_step, ~] = step(sys, t);
[y_imp, ~]  = impulse(sys, t);

u = 2*sin(0.4*t) + 2.5;
y_var = lsim(sys, u, t, x0);

% 4. Gráficos de resultados
figure(1);
plot(t, y_step(:,1), 'b-', 'LineWidth', 1.8); hold on;
plot(t, y_step(:,2), 'r--', 'LineWidth', 1.8);
grid on; xlabel('Tiempo [s]'); ylabel('Nivel [m]');
title('Respuesta al escalón unitario u(t) = 1 [m^3/s]');
legend('Estanque 1 (h_1)', 'Estanque 2 (h_2)', 'Location', 'southeast');

figure(2);
plot(t, y_imp(:,1), 'b-', 'LineWidth', 1.8); hold on;
plot(t, y_imp(:,2), 'r--', 'LineWidth', 1.8);
grid on; xlabel('Tiempo [s]'); ylabel('Nivel [m]');
title('Respuesta al impulso unitario');
legend('Estanque 1 (h_1)', 'Estanque 2 (h_2)', 'Location', 'northeast');

figure(3);
subplot(2,1,1);
plot(t, u, 'k-', 'LineWidth', 1.6);
grid on; xlabel('Tiempo [s]'); ylabel('Caudal [m^3/s]');
title('Caudal de entrada variable u(t) = 2 sin(0.4t) + 2.5');

subplot(2,1,2);
plot(t, y_var(:,1), 'b-', 'LineWidth', 1.8); hold on;
plot(t, y_var(:,2), 'r--', 'LineWidth', 1.8);
grid on; xlabel('Tiempo [s]'); ylabel('Nivel [m]');
title('Respuesta de los estanques ante caudal variable (lsim)');
legend('Estanque 1 (h_1)', 'Estanque 2 (h_2)', 'Location', 'southeast');

% 5. Verificación numérica de polos, equilibrio y caudales estacionarios
polos = pole(sys);
x_eq = -(A \ B);
Qs1_eq = x_eq(1) / Rs1;
Qs2_eq = x_eq(2) / Rs2;

fprintf('Polos del sistema: %.4f [1/s] y %.4f [1/s]\n', polos(1), polos(2));
fprintf('Nivel equilibrio Estanque 1: %.4f m (Qs1 = %.4f m^3/s)\n', x_eq(1), Qs1_eq);
fprintf('Nivel equilibrio Estanque 2: %.4f m (Qs2 = %.4f m^3/s)\n', x_eq(2), Qs2_eq);