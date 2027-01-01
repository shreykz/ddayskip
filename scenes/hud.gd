extends CanvasLayer
signal set_pause(status: bool) # Set pause 

var play_icon := preload("res://assets/play.svg")
var pause_icon := preload("res://assets/pause.svg")

var pause_status := false
@onready var player = get_node("../DoomBody2D")
@onready var hearts: Array[TextureRect] = [
	$Panel/HBoxContainer/TextureRect,
	$Panel/HBoxContainer/TextureRect2,
	$Panel/HBoxContainer/TextureRect3
]
@onready var pause_button = %PauseButton
@onready var game = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	player.health_changed.connect(_on_health_changed)
	_on_health_changed(player.health, player.max_health)
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_health_changed(current: int, maximum: int) -> void:
	for i in range(hearts.size()):
		hearts[i].visible = i < current

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quit_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_pause_button_pressed() -> void:
	pause_status = not pause_status
	set_pause.emit(pause_status)
	if not pause_status:
		pause_button.texture_normal = play_icon
		game.process_mode = Node.PROCESS_MODE_DISABLED
	else:
		pause_button.texture_normal = pause_icon
		game.process_mode = Node.PROCESS_MODE_INHERIT
