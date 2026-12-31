extends Node2D

signal game_won

var total_coins := 0
var gem_touched := false
var run_won := false

var coins_collected := 0
var run_start_msec := 0
var reveal_after_coin_count := 0
@onready var platform_layer_2 : TileMapLayer = $PlatformLayer2
@onready var platform_2_body: StaticBody2D = $StaticBody2D2

func start_run() -> void:
	coins_collected = 0
	run_start_msec = Time.get_ticks_msec()
	platform_layer_2.hide()
	platform_2_body.collision_layer = 0
	
	gem_touched = false
	run_won = false

func collect_coin() -> void:
	coins_collected += 1
	if coins_collected >= reveal_after_coin_count:
		platform_layer_2.show()
		platform_2_body.collision_layer = 1
	_check_win()

func get_elapsed_seconds() -> int:
	return int((Time.get_ticks_msec() - run_start_msec) / 1000.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("game")
	reveal_after_coin_count = maxi(
		get_tree().get_nodes_in_group("coins").size() - 3,
		0
	)
	platform_layer_2.hide()
	
	total_coins = get_tree().get_nodes_in_group("coins").size()
	reveal_after_coin_count = maxi(total_coins - 3, 0)


func _on_doom_gem_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		gem_touched = true
		_check_win()

func _check_win() -> void:
	if not run_won and gem_touched and not (coins_collected >= total_coins):
		run_won = true
		game_won.emit()
