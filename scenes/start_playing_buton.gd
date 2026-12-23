extends Button
signal start_game

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_on_game_start)
	pass # Replace with function body.

func _on_game_start() -> void:
	start_game.emit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
