# Lección 5: Polimorfismo y Métodos Virtuales

Una pregunta lógica al diseñar nuestra clase base `Actor` es: *Si todos los personajes se mueven y se animan, ¿por qué no ponemos la función de animar directamente en el Actor?*

Esta es una excelente oportunidad para hablar de **Polimorfismo**.

## El Contrato (Interfaces / Clases Abstractas)
No todos los personajes se animan igual. Un Jugador salta y corre; una trampa de pinchos (que también podría ser un Actor) quizás solo sube y baja. Además, unos pueden usar `AnimatedSprite2D` y otros herramientas más complejas como `AnimationPlayer`.

Si forzamos la lógica de animación en la clase padre `Actor`, rompemos el principio de flexibilidad. En su lugar, utilizamos un **Método Virtual**:

```gdscript
# En actor.gd
func update_animations() -> void:
    pass # No hace nada por defecto