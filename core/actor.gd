class_name Actor
extends CharacterBody2D

@export var speed: float = 300.0
@export var gravity_multiplier: float = 1.0

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * gravity_multiplier * delta

# Establece que TODOS los actores DEBEN tener esta función,
# pero cada actor (jugador, enemigo) escribirá su propia lógica visual.
func update_animations() -> void:
	pass
