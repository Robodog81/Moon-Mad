extends Node2D

var player
var player_pos

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if player:
		# if the player is found
		player_pos = player.global_position
		
		if player_pos.distance_to(global_position) < 200:
			$Enemy1/RichTextLabel.visible = true
			if Input.is_action_just_pressed("Interact"):
				print("hello world")
		else:
			$Enemy1/RichTextLabel.visible = false
