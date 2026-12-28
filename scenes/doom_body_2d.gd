extends CharacterBody2D

var on_ladder := false
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const LADDER_SPEED = 100.0

@onready var sprite: Sprite2D = $Sprite2D
var animation_timer := 0.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if on_ladder:
		velocity.y = LADDER_SPEED
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction != 0:
		sprite.flip_h = direction < 0 # Flip for left Anim.
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if abs(velocity.x) > 0.0:
		animation_timer += delta
		if animation_timer >= 0.12:
			animation_timer = 0.0
			sprite.frame = (sprite.frame + 1) % sprite.hframes
	else:
		sprite.frame = 0


func _on_ladder_area_body_entered(body: Node2D) -> void:
	if body == self:
		on_ladder = true


func _on_ladder_area_body_exited(body: Node2D) -> void:
	if body == self:
		on_ladder = false

func _ready() -> void:
	add_to_group("player")
