extends Node2D

var transition_progress = 0
var time = 0.0
var pan_dir = 1
var last_click = 0
var last_pos = 0
var finish = false

var active_running = false

const start_y = 1450
const end_y = 865
const CLICKAMT = 7

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.dialog_active:
		active_running = true
		Global.dialog_active = false
		finish = false
		Global.dialog_open = true
		if pan_dir == 1:
			$Layer/Centre/RichTextLabel.text = Global.dialog_contents
	
	if Global.dialog_close:
		active_running = true
		Global.dialog_close = false
		finish = true
	
	#transition_progress = (sin(time / 70) + 1) / 2.0
	if active_running:
		if pan_dir == 1:
			Global.dailog_animation_active = true
			transition_progress += 0.006
			if transition_progress > 1:
				Global.dailog_animation_active = false
				pan_dir = 0
				active_running = false
		else:
			Global.dailog_animation_active = true
			transition_progress -= 0.006
			if finish:
				if transition_progress < 0:
					Global.dailog_animation_active = false
					pan_dir = 1
					$Layer/Centre/RichTextLabel.text = Global.dialog_contents
					active_running = false
					Global.dialog_open = false
			else:
				if transition_progress < 0.33:
					pan_dir = 1
					$Layer/Centre/RichTextLabel.text = Global.dialog_contents
				
	
	var transition_val = clamp(transition_progress, 0, 1)
			
	var gear_cover_progress = smoothstep(0, 1, clamp(transition_val * 3, 0, 1))
	var centre_progress = smoothstep(0, 1, clamp(transition_val * 1.5 - 0.5, 0, 1))
	var gear_progress = gear_cover_progress * 0.5 + centre_progress
	var latch_progress = smoothstep(0, 1, clamp(transition_val * 20 - 6.1665, 0, 1))
	
	var speed = abs(last_pos - gear_progress)
	if !round(gear_progress * CLICKAMT) == last_click:
		last_click = round(gear_progress * CLICKAMT)
		$Click.pitch_scale = 0.6 + speed * 5
		$Click.play()
	last_pos = gear_progress
	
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
