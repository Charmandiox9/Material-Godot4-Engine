# Lección 2: Instanciación y Entornos Estáticos

En esta fase hemos pasado de tener "piezas sueltas" a tener un "sistema funcional". Hemos aplicado conceptos de composición que son fundamentales en el desarrollo de software moderno.

## El Concepto de Instanciación

En lugar de construir al jugador dentro del nivel, hemos **instanciado** la escena `player.tscn`. 
* **Clean Code:** Esto permite que si mañana decidimos cambiar el color del jugador o su lógica de salto, el cambio se refleje automáticamente en todos los niveles donde el jugador esté presente. 
* **Encapsulamiento:** El nivel no sabe *cómo* se mueve el jugador; solo sabe que el jugador es un objeto que puede existir dentro de él.

## Cuerpos Estáticos vs. Cuerpos de Personajes

Hemos introducido un nuevo tipo de cuerpo físico:
1. **`StaticBody2D` (Suelo):** Diseñado para objetos que nunca se mueven por fuerzas o código. Es extremadamente eficiente para el motor de físicas porque no tiene que calcular velocidades ni inercias, solo colisiones.
2. **`CharacterBody2D` (Jugador):** Como vimos, este sí requiere cálculos constantes para procesar el movimiento y la gravedad.

## El Árbol de Escenas como Orquestador

En la arquitectura de nuestro juego, la escena `LevelTest` actúa como un **Orquestador**:
* No contiene lógica pesada.
* Su responsabilidad es organizar dónde están los objetos y cómo interactúan visualmente.
* Mantiene la jerarquía limpia: los datos del nivel están separados de los datos de las entidades.