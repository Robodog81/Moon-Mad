extends CharacterBody2D


const SPEED = 300.0

func _physics_process(delta: float) -> void:
	var direction_horizontal := Input.get_axis("Left", "Right")
	if direction_horizontal:
		velocity.x = direction_horizontal * SPEED
		if direction_horizontal > 0 :
			$AnimatedSprite2D.play("Right")
		else :
			$AnimatedSprite2D.play("Left")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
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
