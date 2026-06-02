%[text] ## **Verifica si una celda está dentro del mapa**
function ok = dentro(cell, rows, cols)
% Verifica si la celda está dentro de los límites
    ok = cell(1) >= 1 && cell(1) <= rows && cell(2) >= 1 && cell(2) <= cols;
end


%[appendix]{"version":"1.0"}
%---
