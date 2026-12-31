extends Node2D

@export var enemy_1_scene: PackedScene = preload("res://Scenes/enemy_1.tscn")
var ending_done = false

func _ready() -> void:
	$CanvasLayer/ColorRect/RichTextLabel.visible = false
	await get_tree().create_timer(2.0).timeout
	var tween = get_tree().create_tween()
	tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 0, 2)

func _process(delta: float) -> void:
	# end conditions
	
	if !ending_done:
		if Global.villagers_home == 11:
			# best ending
			$CanvasLayer/ColorRect/RichTextLabel.text = "The villagers are safe! \n \n You saved all the villagers\n \n You Won\n .Best ending."
			$CanvasLayer/ColorRect/RichTextLabel.visible = true
			ending_done = true
			var tween = get_tree().create_tween()
			tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)
			
		if Global.time_of_day == 360:
			# score based on villagers saved
			$CanvasLayer/ColorRect/RichTextLabel.text = "It is now day! \n \n You saved %s villagers\n \n You helped the village surbive\n.Decent ending." % Global.villagers_home
			$CanvasLayer/ColorRect/RichTextLabel.visible = true
			ending_done = true
			var tween = get_tree().create_tween()
			tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)

		if Global.player_health <= 0:
			# fail
			$CanvasLayer/ColorRect/RichTextLabel.visible = true
			$CanvasLayer/ColorRect/RichTextLabel.text = "You lost all of your health! \n \n No one can save the village now \n \n You failed...\n.Bad ending. "
			ending_done = true 
			var tween = get_tree().create_tween()
			tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)
			
		if Global.chief_dead:
			# fail
			$CanvasLayer/Gong.play()
			$CanvasLayer/ColorRect/RichTextLabel.visible = true
			$CanvasLayer/ColorRect/RichTextLabel.text = "The cheif is dead! \n \n The village has fallen \n \n You failed...\n.Catastrophic ending. "
			ending_done = true
			var tween = get_tree().create_tween()
			tween.tween_property($CanvasLayer/ColorRect, "modulate:a", 1, 2)
	
func _on_timer_timeout() -> void:
	pass
