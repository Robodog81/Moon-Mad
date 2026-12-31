extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$CanvasLayer/BetterHealthWeel.rotation = ($CanvasLayer/BetterHealthWeel.rotation - deg_to_rad((Global.player_max_health - Global.player_health) * (360 / Global.player_max_health))) / 3
	$CanvasLayer/CelestialBgCentred.rotation = deg_to_rad(Global.time_of_day) -deg_to_rad(156.0)
