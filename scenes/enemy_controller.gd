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
var path_follow: PathFollow2D
var path_direction := 1.0
var sprite: Sprite2D

func _ready() -> void:
	add_to_group("enemies")
	patrol_origin_x = global_position.x
	player = get_tree().get_first_node_in_group("player") as CharacterBody2D
	path_follow = get_parent() as PathFollow2D
	sprite = get_node_or_null("Sprite2D") as Sprite2D

	if path_follow != null:
		path_follow.loop = false
		path_follow.rotates = false
		var route := path_follow.get_parent() as Path2D
		if route != null and route.curve != null:
			_smooth_unhandled_corners(route.curve)

func _physics_process(delta: float) -> void:
	cooldown_remaining = maxf(0.0, cooldown_remaining - delta)

	if path_follow != null:
		_patrol_path(delta)
	else:
		_patrol_x_axis(delta)

	_update_player_attack()

func _update_player_attack() -> void:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player") as CharacterBody2D

	if not is_instance_valid(player) or cooldown_remaining > 0.0:
		return

	var enemy_shape := get_node_or_null("CollisionShape2D") as CollisionShape2D
	if enemy_shape == null or enemy_shape.shape == null or enemy_shape.disabled:
		return

	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = enemy_shape.shape
	query.transform = enemy_shape.global_transform
	query.collision_mask = 0xFFFFFFFF
	query.collide_with_bodies = true
	query.collide_with_areas = false
	query.exclude = [get_rid()]

	var overlaps := get_world_2d().direct_space_state.intersect_shape(query, 8)
	for overlap in overlaps:
		var body := overlap.get("collider") as Node2D
		if body != null and body.is_in_group("player"):
			player.take_damage(attack_damage)
			cooldown_remaining = attack_cooldown
			return

func _patrol_path(delta: float) -> void:
	var curve := path_follow.get_parent() as Path2D
	if curve == null or curve.curve == null:
		return

	var path_length := curve.curve.get_baked_length()
	if path_length <= 0.0:
		return

	var next_progress := path_follow.progress + move_speed * delta * path_direction
	if next_progress >= path_length:
		path_follow.progress = path_length
		path_direction = -1.0
	elif next_progress <= 0.0:
		path_follow.progress = 0.0
		path_direction = 1.0
	else:
		path_follow.progress = next_progress

	# Face along the path without rotating the whole character on bends.
	if sprite != null:
		var sample_before := curve.curve.sample_baked(maxf(0.0, path_follow.progress - 2.0))
		var sample_after := curve.curve.sample_baked(minf(path_length, path_follow.progress + 2.0))
		var tangent_x := sample_after.x - sample_before.x
		if absf(tangent_x) > 0.01:
			sprite.flip_h = tangent_x * path_direction < 0.0

func _smooth_unhandled_corners(curve: Curve2D) -> void:
	# Give editor-drawn point-to-point paths gentle bends when no handles were set.
	if curve.point_count < 3:
		return
	for i in range(curve.point_count):
		if curve.get_point_in(i) != Vector2.ZERO or curve.get_point_out(i) != Vector2.ZERO:
			return

	for i in range(curve.point_count):
		var point := curve.get_point_position(i)
		if i == 0:
			curve.set_point_out(i, (curve.get_point_position(i + 1) - point) / 3.0)
		elif i == curve.point_count - 1:
			curve.set_point_in(i, (curve.get_point_position(i - 1) - point) / 3.0)
		else:
			var tangent := (curve.get_point_position(i + 1) - curve.get_point_position(i - 1)) / 6.0
			curve.set_point_in(i, -tangent)
			curve.set_point_out(i, tangent)

func _patrol_x_axis(delta: float) -> void:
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
			#hit_player.take_damage(attack_damage)
			cooldown_remaining = attack_cooldown
			break
	if is_on_wall():
		patrol_direction *= -1.0
