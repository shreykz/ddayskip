extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group('coins')
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.get_node("CoinSFX").play()
		var game = get_tree().get_first_node_in_group("game")
		if game != null:
			game.collect_coin()
		queue_free()
