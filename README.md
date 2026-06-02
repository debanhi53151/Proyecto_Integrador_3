# Proyecto_Integrador_3
Aqui en este proyecto integrador se llevo acabo de planificacion de rutas

# Navegación Autónoma de Robots - Proyecto Integrador 3

Este repositorio contiene la implementación y comparación de diversos algoritmos de planificación de rutas para robots autónomos, abarcando desde enfoques basados en rejillas (Grid-based) hasta estrategias de muestreo aleatorio (Sampling-based).

## 📂 Estructura del Proyecto
El código está organizado de forma modular para garantizar la escalabilidad y el mantenimiento:

* **`actividad.mlx`**: Script principal (orquestador). Es el punto de entrada que inicializa los mapas, ejecuta los algoritmos de navegación y genera el análisis comparativo.
* **`/auxiliar`**: Contiene la lógica modular dividida en:
    * **`Planificacion_Grid/`**: Implementaciones de algoritmos BFS, DFS y A* para navegación en rejillas discretizadas.
    * **`Planificacion_Sampling/`**: Algoritmos RRT y RRT* optimizados con funciones de dirección (`steer.m`) y búsqueda de nodos cercanos (`nearestNode.m`).
    * **`Utilidades/`**: Funciones de soporte esenciales para la visualización de rutas, verificación de colisiones y reconstrucción de trayectorias.

## 🚀 Cómo ejecutar
1. Clona este repositorio en tu equipo.
2. Abre MATLAB y navega a la carpeta raíz del proyecto.
3. El script `actividad.mlx` cargará automáticamente todas las funciones necesarias ejecutando:
   ```matlab
   addpath(genpath('auxiliar'));
