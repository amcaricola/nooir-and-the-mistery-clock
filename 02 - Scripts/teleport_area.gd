extends Node2D
class_name Teleport_area

signal player_is_in 
signal player_is_out

@onready var area_2d: Area2D = %Area2D
@onready var sprite_2d: Sprite2D = %Sprite2D
@export var  teleport_to : Teleport_area
var next_area : String
@export var sprite_is_visible : bool = true
var player_is_inside : bool =  false




func _ready() -> void:
	sprite_2d.visible = sprite_is_visible
	area_2d.body_entered.connect(_body_entered)
	area_2d.body_exited.connect(_body_exited)
	pass

func _process(_delta: float) -> void:
	if !player_is_inside: return 
	if !teleport_to: return 
	if Input.is_key_pressed(KEY_SPACE):
		player_is_inside = false
		GlobalData.progress_loop_time()
		PLAYER.instance.current_area = next_area
		PLAYER.instance.global_position = teleport_to.global_position
		GlobalData.room_counter += 1


func _body_entered(body : Node2D) -> void:
	if body is PLAYER:
		player_is_inside = true
		player_is_in.emit()
		#if Input.is_key_pressed("KEY_SPACE"):

func _body_exited(body : Node2D) -> void:
	if body is PLAYER:
		player_is_inside = false
		player_is_out.emit()
		
		
	
