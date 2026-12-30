extends CanvasLayer

@onready var player = get_node("../DoomBody2D")
@onready var hearts: Array[TextureRect] = [
	$Panel/HBoxContainer/TextureRect,
	$Panel/HBoxContainer/TextureRect2,
	$Panel/HBoxContainer/TextureRect3
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	player.health_changed.connect(_on_health_changed)
	_on_health_changed(player.health, player.max_health)

func _on_health_changed(current: int, maximum: int) -> void:
	for i in range(hearts.size()):
		hearts[i].visible = i < current

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_quit_button_pressed() -> void:
	get_tree().reload_current_scene()
