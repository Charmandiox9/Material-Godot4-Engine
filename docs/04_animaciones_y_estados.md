# Lección 4: Animaciones, Estados y Responsabilidad Única (SRP)

Darle vida a nuestro personaje requiere mostrar animaciones según lo que esté haciendo. Sin embargo, mezclar la lógica de las físicas con la lógica visual es un error muy común que lleva a bugs y código difícil de mantener.

## El Problema de la Sobrescritura
Si ordenamos reproducir la animación de salto (`play("jump")`) en el momento en que se presiona el botón, pero unas líneas más abajo nuestro código de movimiento horizontal ordena reproducir la animación de caminar (`play("walk")`), la animación de salto será sobrescrita en el mismo *frame*. El resultado: nuestro personaje "caminará en el aire".

## La Solución: Separación de Responsabilidades (SRP)
Para aplicar **Clean Code**, hemos separado nuestras funciones basándonos en el Principio de Responsabilidad Única:

1. **`handle_jump()` y `handle_movement()`:** Su única función es realizar operaciones matemáticas y modificar los vectores de velocidad (`velocity.x` y `velocity.y`). No saben que el jugador tiene un Sprite.
2. **`update_animations()`:** Esta función actúa como una **Máquina de Estados básica**. Su única función es observar los resultados matemáticos al final del proceso y tomar decisiones visuales:
   * *¿El jugador no está en el suelo (`not is_on_floor()`)?* Entonces reproduce "jump".
   * *¿La velocidad horizontal no es cero?* Entonces reproduce "walk".
   * *Además*, utiliza el vector de velocidad para saber si el personaje va a la izquierda o derecha y voltea el dibujo usando `sprite.flip_h = velocity.x < 0`.

De esta forma, si en el futuro queremos añadir un estado de "Ataque" o "Daño", no tendremos que enredar el código de las físicas; simplemente añadiremos una nueva condición a nuestro observador de animaciones.