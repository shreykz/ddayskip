extends Control

var speed := 300.0
var children := []
@onready var belts: Array[Control] = [$ImagesConveyorOne, $"../ConveyorTwoControl/ImageConveyorTwo"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(belts)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for belt in belts:
		var children := belt.get_children()

		var rightmost := 0.0
		for i in children:
			rightmost = max(rightmost, i.position.x + i.size.x)

		for i in children:
			i.position.x -= speed * delta
			if i.position.x + i.size.x < 0.0:
				i.position.x = rightmost
				rightmost += i.size.x


func _on_about_game_button_pressed() -> void:
	pass # Replace with function body.
