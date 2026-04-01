# Lección 9: Hitboxes y el Ciclo de Combate

En esta fase hemos cerrado el ciclo de interacción bidireccional: el jugador puede dañar y ser dañado. Para ello, hemos estandarizado la forma en que las entidades interactúan.

## El Patrón Hitbox / Hurtbox
En lugar de calcular el daño basándonos en si dos cuerpos físicos chocan (lo cual es impreciso y problemático), utilizamos nodos `Area2D` dedicados exclusivamente a la gestión del daño:
* **Hitbox (Caja de Golpe):** El área del arma o del cuerpo del enemigo que *inflige* daño. Su máscara (`Mask`) está configurada para buscar a sus objetivos (Capa `Enemies` para la espada, Capa `Player` para el enemigo).
* **Hurtbox (Caja de Vulnerabilidad):** En este nivel básico, el propio `CharacterBody2D` actúa como receptor del daño gracias a la función `take_damage()`.

## Duck Typing en Múltiples Direcciones
Tanto la `Sword` como la `Hitbox` del enemigo utilizan la misma validación lógica: `if body.has_method("take_damage")`.
Esta es una victoria gigantesca de la **Arquitectura Limpia**. Las áreas de daño no necesitan importar ni conocer la clase exacta (`Player` o `Enemy`) del objeto al que golpean. Simplemente envían un mensaje: *"Te he tocado, resta esta cantidad de tu vida"*. 

## Feedback Visual Básico (`await` y `modulate`)
Para indicar al jugador que ha recibido daño sin necesidad de crear animaciones complejas de forma inmediata, utilizamos la propiedad `modulate` del `Sprite2D` combinada con una corrutina temporal:
```gdscript
sprite.modulate = Color.RED
await get_tree().create_timer(0.2).timeout
sprite.modulate = Color.WHITE