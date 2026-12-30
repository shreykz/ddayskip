extends Node2D

@export var enemy_scenes: Array[PackedScene]
@onready var spawn_points = $EnemySpawns.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SpawnTimer.timeout.connect(spawn_enemy)

func spawn_enemy() -> void:
	$SpawnTimer.stop()

	var spawn_count := mini(enemy_scenes.size(), spawn_points.size())
	for i in range(spawn_count):
		var scene := enemy_scenes[i]
		if scene == null:
			continue

		var enemy = scene.instantiate()
		enemy.position = spawn_points[i].position
		add_child(enemy)
