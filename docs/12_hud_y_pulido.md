# Lección 12: Interfaz (HUD) y Coherencia Visual

En esta etapa final, hemos conectado el núcleo del juego (físicas y combate) con la capa visual del usuario.

## 1. El Desfase de Orientación (Sprite Flipping)
Un error común es asumir que `direction > 0` siempre es hacia adelante. 
* **Lección:** El código debe adaptarse al asset. Si el dibujo original del artista mira a la izquierda, la lógica de `flip_h` debe invertirse. 
* **Persistencia de Dirección:** En estados donde la velocidad es 0 (como `ATTACK`), la IA debe seguir calculando la dirección hacia su objetivo para evitar que el personaje ataque "de espaldas".

## 2. El Nodo CanvasLayer
Para el HUD, utilizamos un `CanvasLayer`. Este nodo crea una capa de renderizado independiente. 
* **Por qué:** Si pusiéramos la barra de vida como un nodo normal, se quedaría "atrás" cuando el jugador camina o la cámara se mueve. El `CanvasLayer` asegura que la UI se dibuje directamente sobre la pantalla del monitor, no en el mundo del juego.

## 3. Comunicación Desacoplada (Señales)
El `Player` emite una señal `health_changed`. 
* **Clean Code:** El jugador no sabe que existe una barra de vida. Él solo informa su estado. Esto permite que, si en el futuro borramos el HUD o añadimos efectos de sonido, no tengamos que modificar ni una sola línea del código de combate del jugador.