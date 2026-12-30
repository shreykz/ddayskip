extends CharacterBody2D

@export var move_speed := 90.0
@export var patrol_distance := 180.0
@export var attack_range := 48.0
@export var attack_damage := 1
@export var attack_cooldown := 1.5

var player: CharacterBody2D
var cooldown_remaining := 0.0
var patrol_origin_x := 0.0
var patrol_direction := 1.0

func _ready() -> void:
	add_to_group("enemies")
	patrol_origin_x = global_position.x
	player = get_tree().get_first_node_in_group("player") as CharacterBody2D

func _physics_process(delta: float) -> void:
	cooldown_remaining = maxf(0.0, cooldown_remaining - delta)
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player") as CharacterBody2D
	else:
		var distance_to_player := global_position.distance_to(player.global_position)
		if distance_to_player <= attack_range and cooldown_remaining <= 0.0:
			player.take_damage(attack_damage)
			cooldown_remaining = attack_cooldown

	if global_position.x >= patrol_origin_x + patrol_distance:
		patrol_direction = -1.0
	elif global_position.x <= patrol_origin_x - patrol_distance:
		patrol_direction = 1.0

	velocity.x = patrol_direction * move_speed
	if not is_on_floor():
		velocity += get_gravity() * delta

	move_and_slide()
	
	for i in range(get_slide_collision_count()):
		var hit_player := get_slide_collision(i).get_collider() as CharacterBody2D
		if hit_player != null and hit_player.is_in_group("player") and cooldown_remaining <= 0.0:
			hit_player.take_damage(attack_damage)
			cooldown_remaining = attack_cooldown
			break
	if is_on_wall():
		patrol_direction *= -1.0
