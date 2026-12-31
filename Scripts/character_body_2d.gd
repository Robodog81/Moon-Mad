extends CharacterBody2D

const SPEED = 200.0

@onready var attack_timer = $Attack/AttackTimer
@onready var attack_cooldown = $Attack/AttackCooldown
@onready var attack_sprite = $Attack

func _physics_process(delta: float) -> void:
	# main loop 
	move_and_animate()
	attacks()
	if Global.day_phase == 2:
		check_for_damage()
	
func attacks() -> void:
	if Global.day_phase == 2:
		if Input.is_action_just_pressed("Attack") && attack_cooldown.time_left == 0.0:
			$Attack.look_at(get_global_mouse_position())
			attack_timer.start()
			attack_cooldown.start()
	
	if attack_timer.time_left > 0 :
		$Attack/AnimatedSprite2D.play("swing")
		attack_sprite.visible = true
		$Attack/CollisionPolygon2D.disabled = false
	else :
		attack_sprite.visible = false
		$Attack/CollisionPolygon2D.disabled = true
		

func move_and_animate() -> void:
	# combined player movement and animation
	
	# horiontal
	if !Global.dialog_open:
		var direction_horizontal := Input.get_axis("Left", "Right")
		if direction_horizontal:
			velocity.x = direction_horizontal * SPEED
			if direction_horizontal > 0 :
				$AnimatedSprite2D.play("Right")
			else :
				$AnimatedSprite2D.play("Left")
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
		# vertical
		var direction_vertical := Input.get_axis("Up", "Down")
		if direction_vertical:
			velocity.y = direction_vertical * SPEED
			if direction_vertical > 0 :
				$AnimatedSprite2D.play("Backward")
			else :
				$AnimatedSprite2D.play("Forward")
		else:
			velocity.y = move_toward(velocity.y, 0, SPEED)
		move_and_slide()
		
func check_for_damage() -> void:
	for i in range(get_slide_collision_count()):
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is Node and collider.is_in_group("enemies"):
			if $DamageTimer.time_left == 0:
				Global.player_health -= 10
				$DamageTimer.start()
				$HurtSound.play()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		body.just_hit = true
