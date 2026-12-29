extends CharacterBody2D

var player
var player_pos
var stunned = false
var hurt_timer
var just_hit

var health = 30

func _ready():
	hurt_timer = $HurtTimer
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	if player && !stunned:
		# if player is located and the enemy is not stunned
		player_pos = player.global_position
		velocity += (player_pos - global_position).normalized() * 180
		velocity *= 0.4
	else:
		velocity *= 0
		
	if just_hit:		
		stunned = true
		health -= 10
		hurt_timer.start()
		
		print("Hit, Health: ", health)
		
		just_hit = false
	
	if health <= 0:
		# remove the enemy
		queue_free()
		print("Dead")
	
	move_and_slide()

func _on_hurt_timer_timeout() -> void:
	stunned = false
