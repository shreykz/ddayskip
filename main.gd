extends Node2D
signal hud_toggled(on: bool)

@onready var open_screen = $OpenScreen
@onready var game = $Game
@onready var start_button = $OpenScreen/MarginContainer/VBoxContainer/StartPlayingButon

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game.process_mode = Node.PROCESS_MODE_DISABLED
	start_button.start_game.connect(_on_start_game)
	pass # Replace with function body

func _on_start_game() -> void:
	open_screen.hide()
	game.process_mode = Node.PROCESS_MODE_INHERIT # Start game  

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
