class_name Actor
extends CharacterBody2D

# Exponemos variables base que cualquier actor físico necesitará
@export var speed: float = 300.0
@export var gravity_multiplier: float = 1.0

# Obtenemos la gravedad global del motor
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

# Aplica gravedad
func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * gravity_multiplier * delta
