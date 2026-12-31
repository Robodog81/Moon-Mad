extends CharacterBody2D

@onready var shape_cast: ShapeCast2D = $ShapeCast2D

var player
var player_pos
var stunned = false
var hurt_timer
var just_hit
var home_pos
var target_pos

var health = 30
var dialog_index = 0
var dialog = [
	"Hello player, glad you came \n \n Our village needs your help"]
	

func _ready():
	hurt_timer = $HurtTimer
	player = get_tree().get_first_node_in_group("player")
	
func _physics_process(delta: float) -> void:
	if player:
		# if the player is found
		player_pos = player.global_position
		
		if player_pos.distance_to(global_position) < 200 && dialog_index <= dialog.size():
			if !dialog_index == dialog.size() || Global.dialog_open:
				$RichTextLabel.visible = true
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
					$RichTextLabel.visible = false
		else:
			$RichTextLabel.visible = false
				
func move() -> void:
	if Global.day_phase == 2:
		# mad and attacking the player
		if player && !stunned:
			# if player is located and the enemy is not stunned, move towards the player
			player_pos = player.global_position
			$".".visible = true
			$CollisionShape2D.disabled = false
			
			shape_cast.target_position = (player_pos - global_position).normalized() * 100
			if shape_cast.is_colliding() && !(shape_cast.get_collider(0).name == "CharacterBody2D"):
				velocity = ((player_pos - global_position).normalized() * 180).rotated(deg_to_rad(60)) * 2
			else:
				velocity += (player_pos - global_position).normalized() * 180
			velocity *= 0.4

		else:
			# don't move
			velocity *= 0
	elif  Global.day_phase == 1:
		# run to houses as night falls
		target_pos = home_pos
		velocity += (target_pos - global_position).normalized() * 5
		velocity *= 0.94
			
		if global_position.distance_to(home_pos) < 3:
			# disappear when at the door and stop moving
			velocity *= 0.0
			$".".visible = false
			$CollisionShape2D.disabled = true
		else:
			$".".visible = true
			$CollisionShape2D.disabled = false
	else:
		# day phase 0
		# normal wandering arund house entrance
		if randf() < 0.01:
			target_pos = home_pos + Vector2((randf() - 0.5) * 300, randf() * 150)
		velocity += (target_pos - global_position).normalized() * 4
		velocity *= 0.94
		if global_position.distance_to(home_pos) < 3:
			# disappear when at the door
			$".".visible = false
			$CollisionShape2D.disabled = true
		else:
			$".".visible = true
			$CollisionShape2D.disabled = false
		
	move_and_slide()
	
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
