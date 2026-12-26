extends Node2D

@export var enemy_scene: PackedScene
@onready var spawn_points = $EnemySpawns.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SpawnTimer.timeout.connect(spawn_enemy)

func spawn_enemy() -> void:
	if enemy_scene == null or spawn_points.is_empty():
		return
	
	var enemy = enemy_scene.instantiate() # Initing Enemy Scene
	var point = spawn_points.pick_random()
	enemy.global_position = point.global_position
	add_child(enemy)
