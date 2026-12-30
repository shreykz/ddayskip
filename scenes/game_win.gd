extends CanvasLayer

@onready var title_label: Label = $ColorRect/VBoxContainer/Label
@onready var status_label: Label = $ColorRect/VBoxContainer/Label2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	pass # Replace with function body.

func show_result(won: bool, coins: int, elapsed_seconds: int) -> void:
	title_label.text = "You won! :)" if won else "Game Over!"
	var minutes := int(elapsed_seconds / 60.0)
	var seconds := str(elapsed_seconds % 60).pad_zeros(2)
	status_label.text = "You collected %d coins and played for %d:%s." % [
		coins,
		minutes,
		seconds
	]
	status_label.text = "You collected %d coins and played for %d minutes." % [ coins, minutes ]
	show()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_to_home_button_pressed() -> void:
	get_tree().reload_current_scene()
