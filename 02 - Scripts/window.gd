@tool
extends Node2D
class_name  Window_asset


signal size_has_chage(new_size: String )

enum SIZE {small, medium, big, all}

@onready var sprite_2d: AnimatedSprite2D = %Sprite2D
var current_size : String
@export var size : SIZE : 
	set(value):
		#print(SIZE.keys()[value])
		size_has_chage.emit(SIZE.keys()[value])
		size = value

func _ready() -> void:
	_change_size(SIZE.keys()[size])
	self.size_has_chage.connect(_change_size)
	if GlobalData.is_node_ready():
		GlobalData.current_time_change.connect(_change_time)
	pass

func _change_size (value : String) -> void:
	#print("current size is: ", value)
	match value:
		"small":
			sprite_2d.play("1-morning")
		"medium":
			sprite_2d.play("2-morning")
		"big":
			sprite_2d.play("3-morning")
		"all":
			sprite_2d.play("4-morning")
	current_size = value


func _change_time (value : String) -> void:
	#print("current time is: ", value)
	var sprite_animation : String
	match current_size:
		"small":
			sprite_animation = "1-"
		"medium":
			sprite_animation = "2-"
		"big":
			sprite_animation = "3-"
		"all":
			sprite_animation = "4-"
	
	match value:
		"Morning":
			print("take morning")
			sprite_animation = sprite_animation +  "morning"
		"Noon":
			sprite_animation = sprite_animation +  "noon"
		"Night":
			sprite_animation = sprite_animation +  "night"
	
	#print(value, " - " ,sprite_animation)
	sprite_2d.play(sprite_animation)
