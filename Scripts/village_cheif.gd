extends CharacterBody2D

@onready var shape_cast: ShapeCast2D = $ShapeCast2D

var player
var player_pos
var stunned = false
var hurt_timer
var swap_timer
var dir_timer
var just_hit
var home_pos
var target_pos
var last_dir = 90
var swap_amt = 0
var returning_home = false

var health = 50
var dialog_index = 0
var dialog = [
	"Hello, lucky you came \n \n Our village needs your help",
	"Every night people go missing \n \n We belive it is the monsters of the moon",
	"We just wake up sometimes and someone is gone...",
	"Oh look, night is falling\nI will head inside to saftey \n \n The village is counting on you",]
	

func _ready():
	home_pos = global_position
	hurt_timer = $HurtTimer
	swap_timer = $SwapTimer
	dir_timer = $DirOverride
	player = get_tree().get_first_node_in_group("player")
	target_pos = home_pos
	
func _physics_process(delta: float) -> void:
	if !returning_home:
		move()
	else:
		move_home()
		
	hurt_and_damage()
	if health < 11:
		line_to_home()
		check_for_return_home()
		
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

			if shape_cast.is_colliding():
				var collider = shape_cast.get_collider(0)
				if !(collider == null) && !(collider.name == "CharacterBody2D"):
					var normal = shape_cast.get_collision_normal(0)
					var distance_pos_90 = player_pos.distance_to(global_position + normal.rotated(deg_to_rad(90))) * 10
					var distance_neg_90 = player_pos.distance_to(global_position + normal.rotated(deg_to_rad(-90))) * 10
					if swap_amt > 4:
						dir_timer.start()
						
					if distance_pos_90 < distance_neg_90 || dir_timer.time_left > 0.0:
						# turning pos 90 is closer
						if last_dir == -90:
							# if it just swapped
							swap_timer.start()
							if swap_timer.time_left > 0.0:
								# if time since last swap is small
								swap_amt += 1
								
						velocity += normal.rotated(deg_to_rad(90)) * 180
						last_dir = 90
					else:
						if last_dir == 90:
							# if it just swapped
							swap_timer.start()
							if swap_timer.time_left > 0.0:
								# if time since last swap is small
								swap_amt += 1
								
						velocity += normal.rotated(deg_to_rad(-90)) * 180
						last_dir = -90
		
		
				else:
					velocity += (player_pos - global_position).normalized() * 180
				velocity *= 0.4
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
			
		if global_position.distance_to(home_pos) < 6:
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
		target_pos = home_pos + Vector2(30, 150)
		
		velocity += (target_pos - global_position).normalized() * 4
		velocity *= 0.94
	
	if velocity.length() > 5:
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.pause()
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
		print("Chief Dead")
		Global.chief_dead = true

func line_to_home() -> void:
	$Line2D.set_point_position(0, $Line2D.to_local(global_position))
	$Line2D.set_point_position(1, $Line2D.to_local(home_pos - Vector2(0, 55)))

func check_for_return_home() -> void:
	if global_position.distance_to(home_pos) < 150:
		returning_home = true
		print("going Home!!!")
		
func move_home() -> void:
	# run to houses as night falls
	target_pos = home_pos
	velocity += (target_pos - global_position).normalized() * 5
	velocity *= 0.94
		
	if global_position.distance_to(home_pos) < 6:
		# disappear when at the door and stop moving
		velocity *= 0.0
		$".".visible = false
		$CollisionShape2D.disabled = true
		Global.villagers_home += 1
		queue_free()
	else:
		$".".visible = true
		$CollisionShape2D.disabled = false
		
	if velocity.length() > 5:
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.pause()
	move_and_slide()


func _on_hurt_timer_timeout() -> void:
	stunned = false
