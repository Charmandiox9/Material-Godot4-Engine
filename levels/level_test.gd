extends Node2D

func _ready() -> void:
	var hud_scene = preload("res://ui/hud.tscn")
	var hud_instance = hud_scene.instantiate()
	add_child(hud_instance)
