extends CharacterBody2D

var player
var player_pos
var stunned = false
var hurt_timer
var just_hit
var is_mad = false
var home_pos
var target_pos

var health = 30

func _ready():
	# home pos is set to where the villager is spawned in
	home_pos = global_position
	hurt_timer = $HurtTimer
	player = get_tree().get_first_node_in_group("player")
	target_pos = home_pos

func _physics_process(delta: float) -> void:
	move()
		
	hurt_and_damage()
	
	move_and_slide()

func move() -> void:
	if is_mad:
		if player && !stunned:
			# if player is located and the enemy is not stunned, move towards the player
			player_pos = player.global_position
			velocity += (player_pos - global_position).normalized() * 180
			velocity *= 0.4
		else:
			# don't move
			velocity *= 0
	else :
		if randf() < 0.01:
			target_pos = home_pos + Vector2((randf() - 0.5) * 300, randf() * 150)
		velocity += (target_pos - global_position).normalized() * 4
		velocity *= 0.94

func hurt_and_damage() -> void:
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

func _on_hurt_timer_timeout() -> void:
	stunned = false
