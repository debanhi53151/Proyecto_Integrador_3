function compararMetricas()
% ------------------------------------------------------------
% Función para comparar métricas de BFS, DFS y A*
% ------------------------------------------------------------

    % Ejemplo de métricas (puedes pasar valores reales desde tu código)
    tiempos = [12.5, 8.3, 15.7];   % ms
    pasos   = [40, 55, 30];        % número de pasos
    nombres = {'BFS','DFS','A*'};

    % Gráfica de tiempos
    figure;
    bar(tiempos);
    set(gca,'XTickLabel',nombres);
    ylabel('Tiempo [ms]');
    title('Comparación de tiempos');

    % Gráfica de pasos
    figure;
    bar(pasos);
    set(gca,'XTickLabel',nombres);
    ylabel('Número de pasos');
    title('Comparación de pasos');
end


%[appendix]{"version":"1.0"}
%---
