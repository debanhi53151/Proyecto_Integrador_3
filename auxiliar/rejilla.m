
function grid = rejilla(map, cell_size)
% REJILLA convierte un mapa binario en una rejilla de celdas.
% Cada celda se marca como 1 si contiene algún obstáculo.
% map: matriz binaria (0 libre, 1 obstáculo)
% cell_size: tamaño de celda en píxeles/metros

    % Asegurar que el mapa sea binario lógico
    if ~islogical(map)
        map = map ~= 0;
    end

    [rows, cols] = size(map);

    % Número de celdas en la rejilla
    new_rows = ceil(rows / cell_size);
    new_cols = ceil(cols / cell_size);

    % Inicializar rejilla
    grid = zeros(new_rows, new_cols);

    % Rellenar rejilla
    for i = 1:new_rows
        for j = 1:new_cols
            % Límites del bloque asociado a la celda
            r1 = (i-1)*cell_size + 1;
            c1 = (j-1)*cell_size + 1;
            r2 = min(i*cell_size, rows);
            c2 = min(j*cell_size, cols);

            % Extraer bloque de tamaño cell_size x cell_size
            block = map(r1:r2, c1:c2);

            % Si hay algún obstáculo en el bloque, marcar celda como 1
            if any(block(:))
                grid(i,j) = 1;
            end
        end
    end
end


%[appendix]{"version":"1.0"}
%---
