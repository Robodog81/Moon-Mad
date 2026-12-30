extends Node2D

@export var enemy_1_scene: PackedScene = preload("res://Scenes/enemy_1.tscn")

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	await get_tree().create_timer(2.0).timeout
	var tween = get_tree().create_tween()
	tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 0, 2)

func spawn_enemy(position: Vector2, type: int) -> void:
	var new_enemy = enemy_1_scene.instantiate()
	new_enemy.global_position = position
	add_child(new_enemy)
	
func _on_timer_timeout() -> void:
	#spawn_enemy(Vector2(0, 0), 1)
	pass
