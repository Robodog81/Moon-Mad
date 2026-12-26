extends CharacterBody2D

var player
var player_pos

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if player:
		# if the player is found
		player_pos = player.global_position
		velocity = (player_pos - global_position).normalized() * 180

	move_and_slide()
