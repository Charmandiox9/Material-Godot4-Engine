class_name Player
extends Actor

signal health_changed(new_health: int)

# Referencias a nodos
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sword: Weapon = $Sword

# Variables de estado y combate
@export var max_health: int = 100
@export var speed_with_sword: float = 450.0
@export var can_jump_with_sword: bool = true
@export var jump_velocity: float = -400.0

var current_health: int
var has_sword: bool = false
var is_attacking: bool = false
var base_speed: float

func _ready() -> void:
	base_speed = speed
	current_health = max_health
	# Conectamos la señal de animación para saber cuándo termina el ataque
	sprite.animation_finished.connect(_on_animation_finished)

func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	
	# Solo permitimos controles si NO está atacando
	if not is_attacking:
		handle_jump()
		handle_movement()
		handle_attack()
	else:
		# Si ataca mientras corría, se frena suavemente en lugar de patinar
		velocity.x = move_toward(velocity.x, 0, speed)
	
	move_and_slide()
	update_animations()

# Modificar velocity.y
func handle_jump() -> void:
	# Aplicamos la lógica de bloqueo de salto si tiene la espada
	if has_sword and not can_jump_with_sword:
		return
		
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
		
func handle_attack() -> void:
	if has_sword and Input.is_action_just_pressed("attack") and is_on_floor():
		start_attack()
		
func start_attack() -> void:
	is_attacking = true
	velocity.x = 0 # Se detiene para atacar
	sword.monitoring = true # Encendemos el sensor de daño
	sprite.play("attack_sword")
	
func _on_animation_finished() -> void:
	if sprite.animation == "attack_sword":
		is_attacking = false
		sword.monitoring = false # Apagamos el sensor al terminar el tajo
		
func equip_sword() -> void:
	has_sword = true
	speed = speed_with_sword
	print("¡Espada equipada! Velocidad aumentada.")

# Modificar velocity.x
func handle_movement() -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	
	if direction != 0:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

# Gestionar lo visual observando el estado físico
func update_animations() -> void:
	# Volteado del sprite y de la espada
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0
		sword.scale.x = -1 if velocity.x < 0 else 1
		
	# Si está atacando, no cambiamos la animación.
	# Dejamos que "attack_sword" termine su trabajo.
	if is_attacking:
		return
	
	# Selección de animaciones según el estado has_sword
	var suffix = "_sword" if has_sword else ""
	
	if not is_on_floor():
		sprite.play("jump" + suffix) 
	elif velocity.x != 0:
		var anim_move = "run" if has_sword else "walk"
		sprite.play(anim_move + suffix)
	else:
		sprite.play("idle" + suffix)
		
# Esta es la función que el enemigo está buscando (Duck Typing)
func take_damage(amount: int) -> void:
	current_health -= amount
	health_changed.emit(current_health)
	print("¡Ouch! Vida del jugador: ", current_health)
	
	# Efecto visual rápido: parpadeo rojo usando una corrutina
	sprite.modulate = Color.RED
	await get_tree().create_timer(0.2).timeout
	sprite.modulate = Color.WHITE
	
	if current_health <= 0:
		die()
		
# Gestionar la derrota
func die() -> void:
	print("¡GAME OVER!")
	get_tree().reload_current_scene()
