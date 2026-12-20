extends TextureButton # Toggles sound

@export var on_texture: Texture2D
@export var off_texture: Texture2D

var sound_on : bool = true 

# Toggle
func _toggle_sound() -> void:
	sound_on = !sound_on # Change boolean vlaue
	texture_normal = on_texture if sound_on else off_texture
	return


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_toggle_sound)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
