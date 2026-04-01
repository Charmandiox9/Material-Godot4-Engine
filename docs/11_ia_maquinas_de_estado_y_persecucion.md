# Lección 11: IA, Máquinas de Estado (FSM) y Persecución

Para dar inteligencia a los enemigos, hemos abandonado los múltiples condicionales `if` y hemos implementado una **Máquina de Estados Finitos (FSM)**.

## 1. El uso de `enum` (Enumeradores)
Un `enum` nos permite crear una lista estricta de estados (`PATROL`, `CHASE`, `ATTACK`). La variable `current_state` solo puede contener uno de estos valores a la vez. 
* **Clean Code:** Esto previene "bugs de estados imposibles", como un enemigo que intenta patrullar y atacar simultáneamente. En el `_physics_process`, usamos `match` (el equivalente a `switch` en otros lenguajes) para derivar la lógica limpiamente hacia funciones específicas como `process_patrol()` o `process_chase()`.

## 2. Detección por Área (El Patrón Radar)
Añadimos un `Area2D` amplio llamado `DetectionZone` con una máscara configurada solo para el Jugador.
* Al entrar (`body_entered`), el enemigo guarda la referencia en memoria (`player_ref`) y cambia su estado a `CHASE`.
* Al salir (`body_exited`), borra la referencia (`null`) y vuelve a `PATROL`.

## 3. Matemáticas Vectoriales Básicas para IA
En el estado de persecución, no usamos direcciones predefinidas. Usamos cálculo en tiempo real:
```gdscript
var dir_to_player = sign(player_ref.global_position.x - global_position.x)