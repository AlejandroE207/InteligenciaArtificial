clc 
clear

%INICIALIZACION DE PESOS
w = [rand() rand() rand()];
disp("Pesos iniciales:")
disp(w);

%DEFINICION DE ENTRADAS Y SALIDAS DESEADAS
x = [-1 -1 -1 -1;
      0 0 1 1; 
      0 1 0 1;];

yd = [1 0 1 0];
y0 = [0 0 0 0];

%INICIALIZACION DE PARAMETROS DE ENTRENAMIENTO
tsum = 0;
alpha = 0.5;
epocas = 0;
error = [2 4 6 8];

%VECTORES PARA GRAFICAR
histError = [];
histW = [];

%ENTRENAMIENTO
while any(error ~=0)
    epocas = epocas + 1;
    %Bucle para los patrones
    for p = 1:1:4
        %Bucle para las entradas (incluye umbral)
        for i=1:1:3
            tsum = tsum + w(i) * x(i,p); %Suma total
        end
        
        %Comparacion de estados 
        if tsum > 0
            y0(p) = 1;
        else
            y0(p) = 0;
        end;
        tsum = 0;

        %Calculo del error
        error(p) = yd(p) - y0(p);

        %Actualizacion de pesos
        for i = 1:1:3
            w(i) = w(i) + alpha * error(p) * x(i,p);
        end
    end
    %Guarda datos para los graficos
    histError(end+1) = mean(error.^2);
    histW(end+1,:) = w;

    %Mostrar Resultados por epoca
    fprintf("Epoca %d:n",epocas);
    fprintf('   Pesos: w0=%.4f, w1=%.4f, w2=%.4f\n', w(1), w(2), w(3));
    fprintf('   Salidas obtenidas: [%d %d %d %d]\n', y0);
    fprintf('   Error cuadrático medio: %.4f\n\n', histError(end));
end

% Resultados finales
disp("Pesos Finales:");
disp(w);
disp("Salidas obtenidas:");
disp(y0);
disp("Épocas necesarias:");
disp(epocas);

%GRAFICAS
subplot(2,1,1);
plot(histError,'-o');
xlabel('Épocas');
ylabel('Error cuadrático medio');
title('Evolución del Error');

% Gráfico de los pesos
subplot(2,1,2);
plot(histW);
xlabel('Épocas');
ylabel('Valor de pesos');
title('Evolución de los Pesos');
legend('w0','w1','w2');
grid on;

% GRAFICO DE LOS PATRONES Y FRONTERA
figure;
hold on;

% Clase 0 (yd == 0)
scatter(x(2, yd==0), x(3, yd==0), 80, 'r', 'o', 'filled');

% Clase 1 (yd == 1)
scatter(x(2, yd==1), x(3, yd==1), 80, 'b', 'x', 'LineWidth', 2);

% Crear la recta de separación con la ecuación correcta
x_vals = linspace(-2, 2, 100); % Modificado el rango de x_vals
y_vals = (-w(2)/w(3))*x_vals + (w(1)/w(3));

plot(x_vals, y_vals, 'g-', 'LineWidth', 2);

title('Frontera de decisión del Perceptrón');
xlabel('x1');
ylabel('x2');
legend('Clase 0','Clase 1','Frontera','Location','best');
grid on;

% Establecer límites de los ejes de -2 a 2
axis([-2 2 -2 2]);
set(gca, 'XTick', -2:1:2);
set(gca, 'YTick', -2:1:2);
hold off;

%Exportacion a txt
file = fopen('config_morgan.txt','w');
fprintf(file,'w0,w1,w2,alpha\n');
fprintf(file,'%.4f,%.4f,%.4f,%.4f,%.4f', w,alpha);
fclose(file);
