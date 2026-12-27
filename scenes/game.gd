extends Node2D

@export var enemy_scenes: Array[PackedScene]
@onready var spawn_points = $EnemySpawns.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SpawnTimer.timeout.connect(spawn_enemy)

func spawn_enemy() -> void:
	$SpawnTimer.stop()

	var available_points = spawn_points.duplicate()
	available_points.shuffle()

	for scene in enemy_scenes:
		if scene == null or available_points.is_empty():
			continue

		var enemy = scene.instantiate()
		enemy.global_position = available_points.pop_back().global_position
		add_child(enemy)
