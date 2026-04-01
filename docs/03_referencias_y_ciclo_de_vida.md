# Lección 3: Referencias a Nodos y el Ciclo de Vida

Al construir nuestro `Player`, hemos añadido un nodo visual (`AnimatedSprite2D`) y necesitamos controlarlo desde el código. Aquí introducimos conceptos clave sobre cómo los scripts se comunican con los nodos.

## El Ciclo de Vida (El problema del `$`)
En Godot, usar `$NombreDelNodo` es equivalente a buscar un hijo directamente. Sin embargo, no podemos hacer esto al declarar variables globales en la parte superior del script. 

¿Por qué? Porque el script se carga en memoria **antes** de que los nodos hijos se construyan en la escena. Buscar un nodo que aún no existe provoca un error.

## Soluciones y Clean Code

Para resolver esto y mantener nuestro código limpio y robusto (evitando el acoplamiento fuerte), tenemos dos herramientas principales:

1. **`@onready` (Carga Diferida):** Le dice al motor que espere a que la escena esté completamente "lista" (cuando se llama internamente a la función `_ready()`) antes de asignar la variable.
   *Ejemplo:* `@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D`

2. **`@export` con Tipado Estricto (Inyección de Dependencias):**
   Es el enfoque que utilizamos en nuestro `Player`. Declaramos que necesitamos un objeto del tipo `AnimatedSprite2D`, pero no le decimos al script dónde buscarlo. 
   *Ejemplo:* `@export var sprite: AnimatedSprite2D`
   
   **¿Por qué es mejor?** Nos obliga a asignar el nodo manualmente desde el Inspector de Godot. Esto desacopla el script de la estructura exacta del árbol de escenas. Si mañana decidimos renombrar el nodo o cambiar su posición en la jerarquía, nuestro código no se romperá, cumpliendo con principios de diseño de software más sólidos.