extends Node2D

var transition_progress = 0
var time = 0.0
var pan_dir = 1

const start_y = 1450
const end_y = 865

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += 1
	#transition_progress = (sin(time / 70) + 1) / 2.0
	if pan_dir == 1:
		#transition_progress += 0.005
		if transition_progress > 1.3:
			pan_dir = 0
	else:
		transition_progress -= 0.005
		if transition_progress < -0.3:
			pan_dir = 1
	
	var transition_val = clamp(transition_progress, 0, 1)
			
	var gear_cover_progress = smoothstep(0, 1, clamp(transition_val * 3, 0, 1))
	var centre_progress = smoothstep(0, 1, clamp(transition_val * 1.5 - 0.5, 0, 1))
	var gear_progress = gear_cover_progress * 0.5 + centre_progress
	var latch_progress = smoothstep(0, 1, clamp(transition_val * 20 - 6.1665, 0, 1))
	
	$Layer/Centre.position.y = start_y - (centre_progress * (start_y - end_y))
	
	$Layer/GearsL.position.x = -400 - (gear_cover_progress * (-400 - 0))
	$Layer/GearsR.position.x = 400 - (gear_cover_progress * (400 - 0))
	
	$Layer/GearsL/Gear1.rotation = gear_progress * -3
	$Layer/GearsL/Gear2.rotation = gear_progress * 3
	
	$Layer/GearsR/Gear3.rotation = gear_progress * 3
	$Layer/GearsR/Gear4.rotation = gear_progress * -3
	
	$Layer/MixLight.rotation = gear_progress * 3
	$Layer/AddLight.rotation = gear_progress * 3
	
	$Layer/GearsL/LatchL.rotation = deg_to_rad(-135 + latch_progress * 100)
	$Layer/GearsR/LatchR.rotation = deg_to_rad(-220 - latch_progress * 100)
