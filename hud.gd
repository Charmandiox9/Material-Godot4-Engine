extends CanvasLayer

@onready var health_bar = $HealthBar

func _ready():
	var player = get_tree().get_first_node_in_group("player")
	if player:
		health_bar.max_value = player.max_health
		health_bar.value = player.current_health
		player.health_changed.connect(_on_player_health_changed)

func _on_player_health_changed(new_health):
	health_bar.value = new_health
