
%% LAB1
% Pregunta 1 RENC, RESC y Estabilidad
%Daniel Villarroel - Felipe Hidalgo

clear;
clc;
close all;

%%Modelo en espacio de estados

A = [0 1; -5 -2];
B = [0; 10];
C = [1 0];
D = 0;

%Creacion del sistema
sys = ss(A,B,C,D);

%Condiciones iniciales
x0 = [-2; 4];

%Vector de tiempo
t = (0:0.01:10)';

%Entrada escalon unitario
u = ones(size(t));

%%Analisis de estabilidad

polos = pole(sys);

disp('Polos del sistema:');
disp(polos);

if all(real(polos) < 0)
    disp('El sistema es asintoticamente estable.');
else
    disp('El sistema no es asintoticamente estable.');
end

%Grafico de polos
figure(1);

plot(real(polos),imag(polos),'rx', ...
    'MarkerSize',12,'LineWidth',2);

hold on;
xline(0,'k');
yline(0,'k');

grid on;
xlabel('Parte real');
ylabel('Parte imaginaria');
title('Polos del sistema en el plano complejo');

xlim([-3 3]);
ylim([-3 3]);

%%Respuesta de Entrada Cero (RENC)

%Respuesta numerica mediante initial
[y_renc_num,~] = initial(sys,x0,t);

%Respuesta analitica obtenida a mano
y_renc_teo = exp(-t).*(-2*cos(2*t)+sin(2*t));

%Grafico comparativo
figure(2);

plot(t,y_renc_teo,'b','LineWidth',2);
hold on;

plot(t,y_renc_num,'r--','LineWidth',1.5);

grid on;
xlabel('Tiempo [s]');
ylabel('Desviacion angular y(t)');
title('Respuesta de Entrada Cero (RENC)');

legend('RENC teorica','RENC numerica', ...
    'Location','best');

%%Respuesta de Estado Cero (RESC)

%Respuesta numerica mediante step
[y_resc_num,~] = step(sys,t);

%Respuesta analitica obtenida a mano
y_resc_teo = 2-exp(-t).*(2*cos(2*t)+sin(2*t));

%Grafico comparativo
figure(3);

plot(t,y_resc_teo,'b','LineWidth',2);
hold on;

plot(t,y_resc_num,'r--','LineWidth',1.5);

grid on;
xlabel('Tiempo [s]');
ylabel('Desviacion angular y(t)');
title('Respuesta de Estado Cero (RESC)');

legend('RESC teorica','RESC numerica', ...
    'Location','best');

%%Respuesta total

%Respuesta numerica por superposicion
y_total_num = y_renc_num + y_resc_num;

%Respuesta numerica directa mediante lsim
[y_total_lsim,~,x_total] = lsim(sys,u,t,x0);

%Respuesta analitica obtenida a mano
y_total_teo = 2-4*exp(-t).*cos(2*t);

%Grafico comparativo
figure(4);

plot(t,y_total_teo,'b','LineWidth',2);
hold on;

plot(t,y_total_num,'r--','LineWidth',1.5);

plot(t(1:50:end),y_total_lsim(1:50:end), ...
    'ko','MarkerSize',4);

grid on;
xlabel('Tiempo [s]');
ylabel('Desviacion angular y(t)');
title('Respuesta total del sistema');

legend('Total teorica','Total numerica RENC+RESC', ...
    'Total mediante lsim','Location','best');

%%Verificacion de errores

error_renc = max(abs(y_renc_teo-y_renc_num));
error_resc = max(abs(y_resc_teo-y_resc_num));
error_total = max(abs(y_total_teo-y_total_num));
error_lsim = max(abs(y_total_teo-y_total_lsim));

fprintf('\nERRORES MAXIMOS ABSOLUTOS\n');

fprintf('Error RENC: %.4e\n',error_renc);
fprintf('Error RESC: %.4e\n',error_resc);
fprintf('Error total: %.4e\n',error_total);
fprintf('Error lsim: %.4e\n',error_lsim);

%%Verificacion de condiciones iniciales

fprintf('\nCONDICIONES INICIALES\n');

fprintf('y(0) = %.4f\n',x_total(1,1));
fprintf('dy(0)/dt = %.4f\n',x_total(1,2));

fprintf('\nVALOR FINAL SIMULADO\n');
fprintf('y(10) = %.4f\n',y_total_lsim(end));
