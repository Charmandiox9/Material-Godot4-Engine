class_name Weapon
extends Area2D

@export var damage: int = 10

func _on_body_entered(body: Node2D) -> void:
	# Duck Typing: En lugar de preguntar "¿Eres un enemigo?",
	# preguntamos "¿Tienes la capacidad de recibir daño?".
	# Esto es Clean Code: Desacopla el arma del tipo de entidad.
	if body.has_method("take_damage"):
		body.take_damage(damage)
		print("¡Golpe asestado! Daño: ", damage)
