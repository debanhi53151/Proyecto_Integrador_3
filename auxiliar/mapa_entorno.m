function mapa_entorno()
    % Mapa de entorno tipo laberinto
    % 1 = pared, 0 = camino
    
    entorno = [
        1 1 1 1 1 1 1 1;
        1 0 0 0 1 0 0 1;
        1 0 1 0 0 0 1 1;
        1 0 1 1 1 0 0 1;
        1 0 0 0 1 0 1 1;
        1 1 1 0 0 0 0 1;
        1 0 0 0 1 1 0 1;
        1 1 1 1 1 1 1 1
    ];

    % Crear figura
    figure;
    imagesc(entorno);           % Mostrar la matriz como imagen
    colormap(gray);             % Escala de grises
    axis equal tight;           % Ajustar proporciones
    title('Mapa del entorno');

    % Marcar posiciones especiales
    hold on;
    plot(2,7,'go','MarkerSize',10,'MarkerFaceColor','g'); % Punto verde (inicio)
    plot(7,2,'bo','MarkerSize',10,'MarkerFaceColor','b'); % Punto azul (meta)
    plot(4,8,'rx','MarkerSize',12,'LineWidth',2);         % Marca "X"
    hold off;
end