function map = dibujarMapa(q_inicio, q_final)
% Laberinto intermedio fijo con mapMaze

    % Fijar semilla para reproducibilidad
    rng(42);   % cualquier número, pero siempre el mismo

    % Parámetros del laberinto
    passageWidth = 6;
    wallThickness = 2;
    mapSize = [30 20];
    mapResolution = 3;

    % Generar el mapa tipo laberinto (siempre igual gracias a rng)
    map = mapMaze(passageWidth, wallThickness, ...
                  'MapSize', mapSize, ...
                  'MapResolution', mapResolution);

    % Visualizar
    figure;
    show(map);
    title('Binary Occupancy Grid - Laberinto');
    xlabel('X [meters]');
    ylabel('Y [meters]');
    hold on;

    % Dibujar inicio y meta
    plot(q_inicio(1), q_inicio(2), 'go', 'MarkerSize', 8, 'LineWidth', 2);
    plot(q_final(1), q_final(2), 'bo', 'MarkerSize', 8, 'LineWidth', 2);

    axis([0 mapSize(1) 0 mapSize(2)]);
    % Aquí limitas la vista 
    axis([5 30 5 20]); axis equal;
    axis equal;
    map=occupancyMatrix(map)
end






%[appendix]{"version":"1.0"}
%---
