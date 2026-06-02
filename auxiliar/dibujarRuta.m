function dibujarRuta(mapa, ruta, titulo)
    % Mostrar el mapa con fondo negro y obstáculos blancos
    imagesc(mapa);                 % ahora 0 = fondo, 1 = obstáculo
    colormap([0 0 0; 1 1 1]);      % 0 = negro, 1 = blanco
    axis image;                    % proporción real
    axis tight;                    % sin espacios vacíos
    grid on;

    xlabel('X (columnas)');
    ylabel('Y (filas)');
    title(titulo, 'FontSize', 14, 'FontWeight', 'bold');

    hold on;
    plot(ruta(:,2), ruta(:,1), 'c-', 'LineWidth', 2);               % ruta en cyan
    plot(ruta(1,2), ruta(1,1), 'go','MarkerFaceColor','g');         % inicio
    plot(ruta(end,2), ruta(end,1), 'bo','MarkerFaceColor','b');     % meta
    hold off;
end



%[appendix]{"version":"1.0"}
%---
