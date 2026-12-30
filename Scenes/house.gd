extends Node2D

@export var enemy_1_scene: PackedScene = preload("res://Scenes/enemy_1.tscn")


func _ready() -> void:
	spawn_enemy(Vector2(0, 50), 0);

func _process(delta: float) -> void:
	pass
	

func spawn_enemy(position: Vector2, type: int) -> void:
	var new_enemy = enemy_1_scene.instantiate()
	new_enemy.global_position = position
	add_child(new_enemy)
