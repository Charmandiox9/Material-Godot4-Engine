# Lección 7: Enemigos, Herencia Práctica y Sensores (RayCast2D)

En esta lección hemos creado a nuestro primer enemigo, dándole vida, inteligencia básica y la capacidad de interactuar con el sistema de combate que creamos en la lección anterior.

## 1. La Herencia en Acción (`extends Actor`)
Nuestro enemigo es un `CharacterBody2D`, pero su script dice `extends Actor`. Gracias a esto, **no tuvimos que programar la gravedad ni crear variables para calcular caídas**. Simplemente llamamos a `apply_gravity(delta)` en el ciclo de físicas. Esto demuestra el poder de la herencia en la Programación Orientada a Objetos: código más limpio, menos repetitivo y centralizado.

## 2. Sensores del Entorno: El Nodo `RayCast2D`
Para la Inteligencia Artificial (IA) del enemigo, introducimos el nodo `RayCast2D`. Es como un puntero láser invisible que detecta colisiones en una línea recta.
* Lo posicionamos apuntando hacia el suelo, ligeramente adelante del enemigo.
* En el código, preguntamos `not edge_detector.is_colliding()`. Si el láser no choca con nada, significa que hay un precipicio frente al enemigo, por lo que le ordenamos darse la vuelta. Esto, sumado a la función nativa `is_on_wall()`, crea un sistema de patrullaje robusto en apenas tres líneas de código.

## 3. Cerrando el Ciclo de Combate (Duck Typing)
En la lección anterior, nuestra espada buscaba un método llamado `take_damage()` antes de hacer daño. Aquí hemos implementado esa función. 

Al separar la lógica de esta forma (el arma hace el daño, el enemigo decide qué hacer con su propia vida), evitamos el "Código Espagueti". Cuando la vida (`current_health`) llega a cero, llamamos a `queue_free()`, una función vital en Godot que destruye el nodo de forma segura y libera la memoria RAM que estaba ocupando.

## 4. Gestión del Ciclo de Muerte y Señales Visuales

Un error común es eliminar un objeto (`queue_free()`) antes de que sus efectos visuales terminen. Para nuestro repositorio, hemos implementado una solución basada en **Estados de Guardia** y **Señales de Animación**:

### El estado `is_dead`
Al morir, activamos un booleano `is_dead`. En el `_physics_process`, usamos un "Early Return":
```gdscript
if is_dead: return