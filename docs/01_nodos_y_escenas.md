# Lección 1: Nodos, Escenas y Arquitectura Limpia

En Godot, todo se construye mediante **Nodos** (bloques de funcionalidad básica) que se agrupan en **Escenas** (objetos complejos reutilizables). En esta primera etapa, hemos construido nuestro `Player` y establecido las bases de nuestra Programación Orientada a Objetos (POO).

## Composición de la Escena del Jugador (`player.tscn`)

Nuestro jugador no es un bloque monolítico de código, sino la suma de tres nodos específicos, cada uno con una única responsabilidad:

1. **`CharacterBody2D` (Nodo Raíz):** Es el cuerpo físico. Le dice al motor de físicas de Godot que este objeto será movido mediante código (no por fuerzas físicas simuladas como empujones), pero que aún así debe respetar las colisiones del entorno (no atravesar paredes).
2. **`AnimatedSprite2D`:** Es la representación visual. Su única función es renderizar una seria de imagenes. No sabe nada sobre colisiones ni movimiento.
3. **`CollisionShape2D`:** Es la "Hitbox". Define la forma matemática (en este caso, un rectángulo) que el motor de físicas utilizará para calcular si el `CharacterBody2D` ha chocado con algo.

## Arquitectura y Clean Code: La clase `Actor`

Para cumplir con el principio DRY (Don't Repeat Yourself) y el principio Abierto/Cerrado (SOLID), hemos implementado herencia.

* **`core/actor.gd`:** Es una clase base (`class_name Actor`). Contiene la lógica universal de cualquier entidad física del juego, como la aplicación de la gravedad.
* **`entities/player/player.gd`:** Es la clase específica de nuestro protagonista (`extends Actor`). En lugar de reescribir la gravedad, simplemente llama a `apply_gravity()`. Su código se enfoca exclusivamente en leer los controles del usuario (`Input`) y gestionar el salto y el movimiento horizontal.

Esta separación nos permitirá crear enemigos más adelante que hereden de `Actor`, obteniendo la gravedad gratis, pero implementando su propia Inteligencia Artificial en lugar de leer el teclado.