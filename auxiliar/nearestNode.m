function [q_near, idx_near] = nearestNode(nodes, q_rand)
% ------------------------------------------------------------
% Encuentra el nodo más cercano en el árbol a un punto aleatorio
% nodes   → matriz Nx2 con nodos del árbol
% q_rand  → punto aleatorio [x y]
% q_near  → nodo más cercano
% idx_near→ índice del nodo más cercano
% ------------------------------------------------------------

    if isempty(nodes)
        error('La lista de nodos está vacía');
    end

    % Calcular distancias euclídeas
    dists = vecnorm(nodes - q_rand, 2, 2);

    % Índice del mínimo
    [~, idx_near] = min(dists);

    % Nodo más cercano
    q_near = nodes(idx_near, :);
end


%[appendix]{"version":"1.0"}
%---
