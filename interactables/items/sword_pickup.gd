extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print("¡Algo entró al área!: ", body.name)
	
	if body is Player:
		print("Confirmado: Es el jugador")
		body.equip_sword()
		queue_free()
	else:
		print("No es el jugador, es: ", body.get_class())

func _physics_process(delta: float) -> void:
	var cuerpos = get_overlapping_bodies()
	if cuerpos.size() > 0:
		print("Estoy tocando: ", cuerpos)
