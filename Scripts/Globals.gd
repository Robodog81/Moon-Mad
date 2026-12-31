extends Node

# timekeeping
var advance_time = false
var time_of_day = 0
var day_phase = 0
# dialog triggers
var dialog_active = false
var dialog_contents = ""
var dialog_close = false
var dailog_animation_active = false
var dialog_open = false
# player
var player_max_health = 30
var player_health = player_max_health
# death tracking
var chief_dead = false
var enemies_dead = 0
var villagers_home = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if time_of_day >= 180:
		day_phase = 2
		if time_of_day <= 360:
			time_of_day += delta
		else:
			time_of_day = 360
	elif time_of_day > 20:
		day_phase = 1
