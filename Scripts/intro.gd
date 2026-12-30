extends Node2D

var intro_progress = 0
var direction = 0
var last_click = 0
var last_pos = 0

const CLICKAMT = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SpinnyThing/CelestialBgCentred.rotation = PI
	$DirectionalLight2D.energy = 16
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_EXPO)
	tween.tween_property($DirectionalLight2D, "energy", 0.75, 4.5)
	#$Music.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if direction == 0 && $StartTimer.time_left == 0:
		if intro_progress < 1:
			intro_progress += delta / 5
			$SpinnyThing/CelestialBgCentred.rotation = PI - smootherstep(intro_progress) * PI
		else:
			$SpinnyThing/CelestialBgCentred.visible = false
			direction = 1
			print("Swap1")
	elif direction == 1:
		if intro_progress > 0:
			intro_progress -= delta / 5
			$SpinnyThing/TitleCentred.rotation = PI - smootherstep(intro_progress) * PI
		else:
			direction = 2
			print("Swap2")
	elif direction == 2:
		var tween = get_tree().create_tween()
		tween.set_ease(Tween.EASE_IN)
		tween.set_trans(Tween.TRANS_CIRC)
		tween.tween_property($DirectionalLight2D, "energy", 16, 3)
		direction = 3
		await tween.finished
		print("MENU")
		get_tree().change_scene_to_file("res://Scenes/village_1.tscn")
	
	var speed = abs(last_pos - smootherstep(intro_progress))
	
	if !round(smootherstep(intro_progress) * CLICKAMT) == last_click:
		last_click = round(smootherstep(intro_progress) * CLICKAMT)
		$Click.pitch_scale = 0.6 + speed * 10
		$Click.play()
		
	last_pos = smootherstep(intro_progress)
	
	$BackGears/BigGear.rotation = PI - smootherstep(intro_progress) * PI
	$BackGears/SmallGearBottom.rotation = PI + smootherstep(intro_progress) * PI * 2
	$BackGears/SmallGearTop.rotation = PI + smootherstep(intro_progress) * PI * 2
	
	$FrontGears/MiddleGear.rotation = PI + smootherstep(intro_progress) * PI
	$FrontGears/MediumGear.rotation = PI - smootherstep(intro_progress) * PI * (40.0 / 24.0)
	$FrontGears/SmallGear.rotation = PI + smootherstep(intro_progress) * PI * (40.0 / 24.0) * (24.0 / 16.0)
	
	$DirectionalLight2D.rotation = PI + smootherstep(intro_progress) * PI
	
	
	
func smootherstep(input: float) -> float:
	return(pow(input, 3) * (input * (6 * input - 15) + 10))
