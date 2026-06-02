%[text] ## Verifica si hay colisión entre dos puntos
function col = colision(map, q_near, q_new, safety_marginn)
% ------------------------------------------------------------
% Función de verificación de colisión entre dos puntos
% map           → matriz binaria del entorno (0 libre, 1 ocupado)
% q_near        → punto inicial [x y]
% q_new         → punto final [x y]
% safety_marginn→ margen de seguridad alrededor de obstáculos
% ------------------------------------------------------------

    % Validación de entradas
    if isempty(q_near) || isempty(q_new) || numel(q_near) ~= 2 || numel(q_new) ~= 2
        error('q_near y q_new deben ser vectores [x y]');
    end

    col = false;
    n = max(abs(q_new - q_near));
    if n == 0
        return; % mismo punto, no hay colisión
    end

    for i = 0:n
        pt = round(q_near + i * (q_new - q_near) / n);
        x = pt(1); % columna
        y = pt(2); % fila

        % Validar rango antes de indexar
        if x < 1 || x > size(map,2) || y < 1 || y > size(map,1)
            col = true; return;
        end

        % Revisar ocupación
        if map(y,x) == 1
            col = true; return;
        end

        % Revisar margen de seguridad
        x_min = max(1, x-safety_marginn); 
        x_max = min(size(map,2), x+safety_marginn);
        y_min = max(1, y-safety_marginn); 
        y_max = min(size(map,1), y+safety_marginn);

        if any(any(map(y_min:y_max, x_min:x_max)))
            col = true; return;
        end
    end
end


%[appendix]{"version":"1.0"}
%---
