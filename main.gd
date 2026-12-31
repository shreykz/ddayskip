extends Node2D
signal hud_toggled(on: bool)

@onready var open_screen = $OpenScreen
@onready var game = $Game
@onready var hud = $Game/HUD
@onready var start_button = $OpenScreen/MarginContainer/VBoxContainer/StartPlayingButon
@onready var game_instrutions = $GameInstructions
@onready var about_game_button = $OpenScreen/MarginContainer/VBoxContainer/AboutGameButton
@onready var game_win = $GameWin
@onready var player = $Game/DoomBody2D


var is_game_instructions_visible : bool = false;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_instrutions.visible = is_game_instructions_visible
	game.process_mode = Node.PROCESS_MODE_DISABLED
	start_button.start_game.connect(_on_start_game)
	about_game_button.open_game_instructions_toggled.connect(_on_about_game_toggled)
	player.died.connect(_on_player_died)
	game.game_won.connect(_on_game_won)
	
func _on_player_died() -> void:
	game.process_mode = Node.PROCESS_MODE_DISABLED
	hud.hide()
	game_win.show_result(false, game.coins_collected, game.get_elapsed_seconds())

func _on_game_won() -> void:
	game.process_mode = Node.PROCESS_MODE_DISABLED
	hud.hide()
	game_win.show_result(true, game.coins_collected, game.get_elapsed_seconds())
func _on_about_game_toggled() -> void:
	is_game_instructions_visible = !is_game_instructions_visible
	game_instrutions.visible = is_game_instructions_visible

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and is_game_instructions_visible:
		is_game_instructions_visible = false
		game_instrutions.hide()
		get_viewport().set_input_as_handled()

func _on_start_game() -> void:
	game.start_run() #S
	hud.visible = true
	open_screen.hide()
	game.process_mode = Node.PROCESS_MODE_INHERIT # Start game  



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
