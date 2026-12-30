extends Node2D

var player
var player_pos
var dialog_index = 0
var dialog = [
	"Hello player, glad you came \n \n Our village needs your help"]
	

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if player:
		# if the player is found
		player_pos = player.global_position
		
		if player_pos.distance_to(global_position) < 200 && dialog_index <= dialog.size():
			if !dialog_index == dialog.size() || Global.dialog_open:
				$Enemy1/RichTextLabel.visible = true
				if Input.is_action_just_pressed("Interact") && !Global.dailog_animation_active:
					print("Talking to the old guy")
					if dialog_index < dialog.size():
						Global.dialog_active = true
						Global.dialog_contents = dialog[dialog_index]
						dialog_index += 1
					else:
						Global.dialog_close = true
						Global.dialog_contents = ""
						
						var tween = get_tree().create_tween()
						tween.set_ease(Tween.EASE_IN_OUT)
						tween.set_trans(Tween.TRANS_QUINT)
						tween.tween_property(Global, "time_of_day", 180, 9)
						Global.advance_time = true
			else:
				$Enemy1/RichTextLabel.visible = false
