%[text] ## Reconstruye la ruta en RRT/RRT\*
function ruta = reconstruirRutaRRT(tree, q_goal)
    dists = vecnorm(tree.nodes - q_goal, 2, 2);
    [~, idx] = min(dists);
    ruta = tree.nodes(idx,:);
    while tree.parent(idx) ~= 0
        idx = tree.parent(idx);
        ruta = [tree.nodes(idx,:); ruta];
    end
end


%[appendix]{"version":"1.0"}
%---
