class_name Player
extends Actor

@export var jump_velocity: float = -400.0

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	
	handle_jump()
	handle_movement()
	
	move_and_slide()

# Gestiona el salto
func handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

# Gestiona el movimiento horizontal
func handle_movement() -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	
	if direction != 0:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
