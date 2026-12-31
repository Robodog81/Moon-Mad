extends Node2D

@export var enemy_1_scene: PackedScene = preload("res://Scenes/enemy_1.tscn")
@export var chief_scene: PackedScene = preload("res://Scenes/village_cheif.tscn")

@export var house_type: int

@onready var normal_collision: CollisionShape2D = $NormalHouse/StaticBody2D/CollisionShape2D
@onready var chief_collision: CollisionShape2D = $ChiefHouse/StaticBody2D/CollisionShape2D

func _ready() -> void:
	if house_type == 0:
		$NormalHouse.visible = true
		$ChiefHouse.visible = false
		normal_collision.disabled = false
		chief_collision.disabled = true
	else:
		$NormalHouse.visible = false
		$ChiefHouse.visible = true
		normal_collision.disabled = true
		chief_collision.disabled = false
	spawn_enemy(Vector2(0, 50), house_type);

func _process(delta: float) -> void:
	pass
	

func spawn_enemy(position: Vector2, type: int) -> void:
	print("SPAWN")
	var new_enemy = enemy_1_scene.instantiate()
	match type:
		0:
			new_enemy = enemy_1_scene.instantiate()
		1:
			new_enemy = chief_scene.instantiate()
			
	new_enemy.global_position = position
	add_child(new_enemy)
