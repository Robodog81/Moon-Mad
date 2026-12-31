extends Node2D

@export var enemy_1_scene: PackedScene = preload("res://Scenes/enemy_1.tscn")

func _ready() -> void:
	await get_tree().create_timer(2.0).timeout
	var tween = get_tree().create_tween()
	tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 0, 2)

func _process(delta: float) -> void:
	# end conditions
	if Global.player_health <= 0:
		var tween = get_tree().create_tween()
		tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)
		
	if Global.chief_dead:
		var tween = get_tree().create_tween()
		tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)
		
	if Global.time_of_day == 360:
		var tween = get_tree().create_tween()
		tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)

	
func _on_timer_timeout() -> void:
	pass
