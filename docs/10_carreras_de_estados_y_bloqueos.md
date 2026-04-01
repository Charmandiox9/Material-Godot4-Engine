# Lección 10: Carreras de Estados y Bloqueos de Input

Al implementar nuestro ataque, nos topamos con un "Soft-Lock" (el personaje se congela y no responde). Esto nos enseña dos reglas cruciales sobre cómo estructurar el ciclo de físicas (`_physics_process`):

## 1. Nunca apagues el motor de físicas por completo
Un error común es usar un `return` temprano al inicio del proceso físico cuando el personaje hace una acción que le impide moverse (como atacar o recibir daño).
* **El Peligro:** Si hacemos esto, funciones como `apply_gravity()` y `move_and_slide()` dejan de ejecutarse. Si el jugador ataca en el aire, se quedará suspendido flotando.
* **Clean Code:** Debemos separar la *física intrínseca* (gravedad, inercia, colisiones) del *input del jugador*. Cuando el jugador ataca, bloqueamos la lectura de teclas (`handle_movement`), pero dejamos que la gravedad siga haciendo su trabajo.

## 2. Protección de Animaciones en Curso
Si una función ordena reproducir una animación de ataque, pero milisegundos después nuestra función `update_animations()` detecta que el jugador está quieto y ordena reproducir la animación `idle`, la primera se cancela instantáneamente. 
* Si dependemos de la señal `animation_finished` para salir del estado de ataque, el juego se romperá porque esa animación fue interrumpida y nunca terminó.
* **La Solución (Estado de Guardia):** Dentro de `update_animations()`, añadimos un chequeo de estado inicial: `if is_attacking: return`. Esto le dice al código visual: *"No toques nada, deja que la acción actual termine antes de volver a evaluar si el personaje debe caminar o estar quieto"*.

## 3. El Silencio de las Señales: Animaciones en Bucle (Loop)
Un error silencioso muy común ocurre cuando dependemos de la señal `animation_finished` para cambiar el estado de nuestro personaje (por ejemplo, salir del estado `is_attacking = false`).

**La regla de Godot 4:** Si una animación tiene el botón de **Loop (Bucle)** activado en el panel de SpriteFrames, la señal `animation_finished` **nunca se emitirá**. El motor asume que la animación no ha terminado, sino que simplemente ha reiniciado un ciclo, emitiendo en su lugar la señal `animation_looped`.

* **Clean Code & Diseño:** Las animaciones de estado continuo (correr, estar quieto, caer) deben tener el Loop activado. Las animaciones de acción puntual (atacar, recibir daño, morir) deben tener el Loop **desactivado** para garantizar que el flujo del código (las señales) pueda continuar y limpiar el estado del jugador.