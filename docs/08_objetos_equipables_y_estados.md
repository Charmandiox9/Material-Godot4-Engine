# Lección 8: Objetos Equipables y Gestión de Estados

En esta lección hemos implementado una mecánica de "Power-up" o equipamiento que altera no solo lo visual, sino también las estadísticas físicas del jugador.

## 1. El Patrón State (Estados)
Hemos introducido una variable booleana `has_sword`. En lugar de crear un objeto "JugadorConEspada" diferente, el mismo objeto `Player` cambia su comportamiento basado en este estado.
* **Impacto en Físicas:** La velocidad (`speed`) se actualiza dinámicamente al equipar el arma.
* **Impacto en Control:** Se añade una condición en `handle_jump` que permite bloquear o permitir el salto según el equipamiento.

## 2. Animaciones Dinámicas (Sufijos)
Para evitar un código lleno de `if/else`, hemos utilizado una técnica de **Sufijos de String**:
```gdscript
var suffix = "_sword" if has_sword else ""
sprite.play("run" + suffix)
```

## 3. Diseño de Interactuables (Pickups)
Al crear el objeto en el mundo (`SwordPickup`), aplicamos dos principios de diseño de juegos importantes:

* **Hitboxes Amigables:** El `CollisionShape2D` del objeto es intencionalmente más grande que su representación visual (`Sprite2D`). Esto mejora la experiencia del usuario (UX), asegurando que el jugador no necesite una precisión milimétrica para recoger el objeto.
* **Máscaras Estrictas:** Configuramos el `Area2D` para que su "Mask" solo detecte la capa `Player`. Al ignorar la capa de enemigos o físicas del mundo, optimizamos el rendimiento y evitamos bugs donde otros actores activen el evento de recogida.