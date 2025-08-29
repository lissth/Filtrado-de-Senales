%GARCIA HERNANDEZ KARLA LISSETH
%2021302472
clc; %Cleans command window
clear; %cleans the memory
close all; 

Xn = [1;2;3;4;5]; %Muestras
N= length(Xn); %Cantidad de muestras 

n = 0:N-1; %Posición de la muestra de 0 hasta N-1
me= n.' * n; %valores de los exponentes para  Wn (matriz exponentes)
    
for K = 0:N-1
        for q = 0:N-1
            Wn = exp((-i * 2 * pi * me)/N); %Núcleo (multiplicación con los valores de los exponentes)
        end     
end

 X = Wn * Xn; %multiplicación de la matriz
 disp('NÚCLEO = Wn')
 disp(Wn); %impresión del núcleo

% Imprime los resultados
disp('TRANSFORMADA DISCRETA DE FOURIER:');
for i = 1:length(X)
    fprintf('Xk%d = (%0.4f) + (%0.4fi)\n', i-1, real(X(i)), imag(X(i)));
end

% SE CALCULA LA TRANSFORMADA DISCRETA DE FOURIER con la función fft
Xk = fft(Xn); 
% Imprime los resultados
disp('TRANSFORMADA DISCRETA DE FOURIER CON LA FUNCIÓN FFT:');
for i = 1:length(Xk)
    fprintf('Xk%d = (%0.4f) + (%0.4fi)\n', i-1, real(Xk(i)), imag(Xk(i)));
end

%GRÁFICAS
figure(1);
% magnitud y la fase de la DFT
magX = abs(X); %valor absoluto
fasX = angle(X); 
% Magnitud 
subplot(2, 1, 1);
%stem representa la secuencia de datos con puntos y líneas verticales
stem(0:N-1, magX, 'm', 'LineWidth', 1); %ubicaciones en el eje x, ubicaciones en el eje y
%color (magenta) y ancho de linea 
title('Magnitud de DFT');
ylabel('Magnitud');
% Fase
subplot(2, 1, 2);
stem(0:N-1, rad2deg(fasX), 'c', 'LineWidth', 1); %color celeste
title('Fase de DFT');
ylabel('Fase');

figure(2);
% magnitud y la fase de la DFT
magXk = abs(Xk);
fasXk = angle(Xk);
% Magnitud 
figure;
subplot(2, 1, 1);
stem(0:N-1, magXk, 'b', 'LineWidth', 1); %color azul
title('Magnitud de DFT con funcion ftt');
ylabel('Magnitud');
% Fase
subplot(2, 1, 2);
stem(0:N-1, rad2deg(fasXk), 'r', 'LineWidth', 1); %color rojo
title('Fase de DFT con funcion ftt');
ylabel('Fase');