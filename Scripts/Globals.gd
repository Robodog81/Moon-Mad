extends Node

var advance_time = false
var time_of_day = 0
var dialog_active = false
var dialog_contents = ""

var day_phase = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if advance_time:
		time_of_day += delta
		print(time_of_day)
