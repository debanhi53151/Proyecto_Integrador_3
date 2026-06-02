
function grid = CrearRejilla(map, cell_size)
    if nargin < 2
        error('CrearRejilla requiere dos argumentos: map y cell_size');
    end

    disp('map recibido en CrearRejilla:');
    whos map

    [rows, cols] = size(map);
    new_rows = floor(rows / cell_size);
    new_cols = floor(cols / cell_size);
    grid = zeros(new_rows, new_cols);

    for i = 1:new_rows
        for j = 1:new_cols
            block = map((i-1)*cell_size+1 : i*cell_size, ...
                        (j-1)*cell_size+1 : j*cell_size);
            if any(block(:) == 1)
                grid(i,j) = 1;
            end
        end
    end
end

%[appendix]{"version":"1.0"}
%---
