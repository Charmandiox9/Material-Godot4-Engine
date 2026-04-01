class_name Player
extends Actor

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var jump_velocity: float = -400.0

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	handle_jump()
	handle_movement()
	move_and_slide()
	
	update_animations()

# Modificar velocity.y
func handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

# Modificar velocity.x
func handle_movement() -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	
	if direction != 0:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

# Gestionar lo visual observando el estado físico
func update_animations() -> void:
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0
		
	if not is_on_floor():
		sprite.play("jump") 
	elif velocity.x != 0:
		sprite.play("walk")
	else:
		sprite.play("idle")
