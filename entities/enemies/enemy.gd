class_name Enemy
extends Actor

enum State { PATROL, CHASE, ATTACK }
var current_state: State = State.PATROL

@export var max_health: int = 30
@export var walk_speed: float = 100.0
@export var chase_speed: float = 150.0
@export var attack_damage: int = 10

var current_health: int
var is_dead: bool = false # Estado de guardia
var direction: int = -1
var player_ref: Node2D = null

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var edge_detector: RayCast2D = $RayCast2D

func _ready() -> void:
	current_health = max_health
	# Conectamos la señal de finalización de animación por código
	sprite.animation_finished.connect(_on_animation_finished)

func _physics_process(delta: float) -> void:
	if is_dead: return
	apply_gravity(delta)
	
	match current_state:
		State.PATROL:
			process_patrol()
		State.CHASE:
			process_chase()
		State.ATTACK:
			velocity.x = 0
			# NUEVO: Forzar que mire al jugador mientras lo golpea
			if player_ref:
				var dir_to_p = sign(player_ref.global_position.x - global_position.x)
				if dir_to_p != 0: 
					direction = int(dir_to_p)
		
	move_and_slide()
	update_animations()

# Lógica de patrullaje tranquilo
func process_patrol() -> void:
	if is_on_wall() or not edge_detector.is_colliding():
		turn_around()
	velocity.x = direction * walk_speed
	
# Lógica de persecución furiosa
func process_chase() -> void:
	if player_ref != null:
		# Calculamos si el jugador está a la izquierda (-1) o derecha (1)
		var dir_to_player = sign(player_ref.global_position.x - global_position.x)
		
		# Si la dirección cambia, volteamos al enemigo y su sensor de bordes
		if dir_to_player != 0 and dir_to_player != direction:
			direction = int(dir_to_player)
			edge_detector.position.x = abs(edge_detector.position.x) * direction
			
		# Evitar que se tire por un barranco al perseguir
		if not edge_detector.is_colliding() and is_on_floor():
			velocity.x = 0
		else:
			velocity.x = direction * chase_speed

func turn_around() -> void:
	direction *= -1
	edge_detector.position.x *= -1 

func update_animations() -> void:
	# Si tu sprite original mira a la derecha, usa direction < 0
	# Si tu sprite original mira a la izquierda, usa direction > 0
	if direction != 0:
		sprite.flip_h = direction < 0 
	
	if current_state == State.ATTACK:
		sprite.play("attack")
	elif abs(velocity.x) > 0.1: # Usamos abs para evitar floats cercanos a 0
		sprite.play("run" if current_state == State.CHASE else "walk")
	else:
		sprite.play("idle")

func take_damage(amount: int) -> void:
	# Si ya está muerto, no procesamos más daño
	if is_dead: return
	
	current_health -= amount
	if current_health <= 0:
		is_dead = true
		velocity = Vector2.ZERO
		sprite.play("death")

# Preparar la entidad para ser eliminada
func start_death_sequence() -> void:
	is_dead = true
	velocity = Vector2.ZERO # Se detiene en seco
	sprite.play("death")

# Esta función se ejecuta cuando CUALQUIER animación termina
func _on_animation_finished() -> void:
	if sprite.animation == "death":
		queue_free()
	elif sprite.animation == "attack":
		# Cuando termina de atacar, vuelve a perseguir (si el jugador sigue cerca)
		current_state = State.CHASE


func _on_detection_zone_body_entered(body: Node2D) -> void:
	if body is Player:
		player_ref = body
		current_state = State.CHASE
		print("¡Te veo!")


func _on_detection_zone_body_exited(body: Node2D) -> void:
	if body is Player:
		player_ref = null
		current_state = State.PATROL
		print("Se escapó...")

func _on_hitbox_body_entered(body: Node2D) -> void:
	print("Hitbox del enemigo tocó algo: ", body.name)
	if body.has_method("take_damage") and not is_dead:
		current_state = State.ATTACK
		body.take_damage(attack_damage)
		print("ataque")
