%[text] ## Reconstruye la ruta desde el objetivo al inicio
function ruta = reconstruirRuta(parent, start_cell, goal_cell)
    % Validaciones básicas
    if nargin < 3 || isempty(goal_cell) || numel(goal_cell) ~= 2 || isempty(start_cell) || numel(start_cell) ~= 2
        ruta = [];
        return;
    end

    [rows, cols, ~] = size(parent);
    if any(goal_cell < 1) || any(goal_cell > [rows, cols]) || any(start_cell < 1) || any(start_cell > [rows, cols])
        ruta = [];
        return;
    end

    % Verificar si goal_cell tiene padre
    if all(parent(goal_cell(1), goal_cell(2), :) == 0)
        ruta = [];
        return;
    end

    % --- Reconstruir ruta hacia atrás ---
    max_length = rows * cols; % longitud máxima posible
    ruta = zeros(max_length, 2); % preasignar
    idx = max_length;
    current = goal_cell;

    while ~isequal(current, start_cell)
        ruta(idx, :) = current;
        next_parent = squeeze(parent(current(1), current(2), :))';
        if all(next_parent == 0)
            ruta = [];
            return;
        end
        current = next_parent;
        idx = idx - 1;
    end

    ruta(idx, :) = start_cell;
    ruta = ruta(idx:end, :); % recortar solo la parte útil
end


%[appendix]{"version":"1.0"}
%---
