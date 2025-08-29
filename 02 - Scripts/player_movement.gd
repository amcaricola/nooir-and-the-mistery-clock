extends CharacterBody2D
class_name PLAYER

@onready var animated_sprite_2d: AnimatedSprite2D = %AnimatedSprite2D
static var instance : PLAYER
var current_area : String
const SPEED = 150.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	PLAYER.instance = self


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if !GlobalData.player_can_move: return 

	var direction := Input.get_axis("ui_left", "ui_right")
	animated_sprite_2d.flip_h = true if direction < 0 else false
	if direction:
		animated_sprite_2d.play("walk")
		velocity.x = direction * SPEED
	else:
		animated_sprite_2d.play("iddle")
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
