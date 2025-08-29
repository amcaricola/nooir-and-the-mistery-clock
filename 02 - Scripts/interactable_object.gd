extends Node2D
class_name Interactable_object


signal player_is_in 
signal player_is_out

@onready var sprite_2d: Sprite2D = %Sprite2D
@onready var area_2d: Area2D = %Area2D
@export var dialogue: DialogueResource
@export var imagen: Texture
@export var sprite_is_visible : bool = true


var player_is_inside : bool =  false

func _ready() -> void:
	sprite_2d.visible = sprite_is_visible
	area_2d.body_entered.connect(_body_entered)
	area_2d.body_exited.connect(_body_exited)
	if imagen: sprite_2d.texture = imagen

func _process(_delta: float) -> void:
	if !GlobalData.dialog_can_show : return 
	if !self.visible: return
	if !player_is_inside: return 
	if Input.is_key_pressed(KEY_SPACE):
		if !GlobalData.dialog_is_active:
			if Master.instance:
				Master.instance.sound.play()
			GlobalData.loop_menu_can_show = false
			PLAYER.instance.animated_sprite_2d.play("iddle")
			var dialog_bobble := DialogueManager.show_dialogue_balloon(dialogue,GlobalData.current_time)
			await dialog_bobble.tree_exiting
			GlobalData.loop_menu_can_show = true
			
			


func _body_entered(body : Node2D) -> void:
	if body is PLAYER:
		player_is_inside = true
		player_is_in.emit()
		#if Input.is_key_pressed("KEY_SPACE"):

func _body_exited(body : Node2D) -> void:
	if body is PLAYER:
		player_is_inside = false
		player_is_out.emit()
		
		
	
