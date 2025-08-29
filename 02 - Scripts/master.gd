extends Node
class_name Master

static var instance : Master 
@onready var scenes : Scenes = Scenes.new() 
@onready var scene_controller: Node2D = %SceneController
@onready var music: AudioStreamPlayer = %music
@onready var sound: AudioStreamPlayer = %sound


func _ready() -> void:
	instance = self
	change_scene(scenes.start)


func change_scene (scene: PackedScene) -> void : 
	var child : Node = scene_controller.get_child(0) if scene_controller.get_child(0) else null
	var new_child : Node = scene.instantiate()
	scene_controller.add_child(new_child)
	if child:
		child.queue_free()
	

class Scenes:
	var start : PackedScene =  preload("res://01 - Scenes/start_game.tscn")
	var gameplay : PackedScene =  preload("res://01 - Scenes/gameplay_scene.tscn")
	var ending : PackedScene =  preload("res://01 - Scenes/ending.tscn")
