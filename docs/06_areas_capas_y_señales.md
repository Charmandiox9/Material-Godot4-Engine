# Lección 6: Interacciones, Áreas de Detección y Capas de Colisión

Para crear un sistema de combate escalable, hemos implementado nuestra primera arma (`Sword`). Esto nos introduce a tres conceptos pilares del desarrollo en Godot y la arquitectura limpia:

## 1. El Nodo Area2D (Sensores)
Mientras que un `CharacterBody2D` choca y un `StaticBody2D` bloquea, el `Area2D` es un fantasma. Su responsabilidad no es la física dura, sino la detección. Lo usamos para hitboxes (zonas que hacen daño) y hurtboxes (zonas que reciben daño), zonas de victoria, o triggers para cinemáticas.

## 2. Capas y Máscaras (Layers & Masks)
Para evitar saturar el código con múltiples declaraciones `if` (ej. `if objeto.tipo == "enemigo"`), utilizamos el sistema físico del motor:
* **Layer (Capa):** Define la "identidad" física del objeto. Nuestra espada está en la capa `Player_Attacks`.
* **Mask (Máscara):** Define qué capas puede "ver" o detectar el objeto. Nuestra espada solo tiene máscara para la capa `Enemies`.
Al separar esto, el motor descarta automáticamente colisiones irrelevantes (como la espada golpeando el suelo), optimizando enormemente el rendimiento.

## 3. Señales (Signals) y el Patrón Observer
Godot utiliza un sistema de eventos llamado **Señales**. Cuando otro cuerpo entra en la forma de colisión del `Area2D`, este emite un "grito" (la señal `body_entered`). 
Nuestro script "escucha" ese grito y ejecuta la función `_on_body_entered`.

## 4. Duck Typing (Tipado Pato)
En lugar de acoplar el código preguntando si el objeto golpeado es estrictamente de la clase `Enemy`, aplicamos un principio de diseño limpio llamado *Duck Typing*:
```gdscript
if body.has_method("take_damage"):
    body.take_damage(damage)