function q_new = steer(q_near, q_rand, step_size)
% ------------------------------------------------------------
% Función STEER: avanza desde q_near hacia q_rand con un paso máximo
% q_near     → nodo más cercano [x y]
% q_rand     → punto aleatorio [x y]
% step_size  → tamaño máximo del paso
% q_new      → nuevo nodo generado
% ------------------------------------------------------------

    % Vector dirección
    direction = q_rand - q_near;
    dist = norm(direction);

    if dist <= step_size
        % Si la distancia es menor que el paso, ir directo
        q_new = q_rand;
    else
        % Normalizar dirección y avanzar step_size
        q_new = q_near + (direction / dist) * step_size;
    end
end


%[appendix]{"version":"1.0"}
%---
