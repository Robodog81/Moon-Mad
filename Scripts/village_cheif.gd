extends Node2D

var player
var player_pos
var dialog_index = 0
var dialog = [
	"Hello Player, glad you came",
	"Our village needs your help",
	"It has become a common occourance for the people of this village to go dissappearing over night",
	"Sometimes we just wake up and someone is just, gone..."]

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if player:
		# if the player is found
		player_pos = player.global_position
		
		if player_pos.distance_to(global_position) < 200 && dialog_index <= dialog.size():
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
					Global.advance_time = true
		else:
			$Enemy1/RichTextLabel.visible = false
