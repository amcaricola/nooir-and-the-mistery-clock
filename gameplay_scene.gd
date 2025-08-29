extends Node2D
class_name Gameplay_scene

signal timelineloop_update
var CD : bool = false
@onready var timeloop_control: Control = %"timeloop control"
@onready var player_ui: Player_UI = %"player Ui"
@onready var cat: Interactable_object = %cat
@onready var box: Interactable_object = %box


const player = preload("res://01 - Scenes/player.tscn")
var current_player : PLAYER
@onready var spawn_point: Node2D = %spawn_point

var current_timeline : Array = ["Yard", "Lounge", "Bedroom" ]
var backup_rooms : Array = ["Kitchen","office", "bathroom" ]

@onready var teleport_ancla : Dictionary[String, Teleport_area] = {
	"Kitchen": %ancla_to_cocina,
	"Lounge": %ancla_to_sala,
	"Bedroom": %ancla_to_cuarto,
	"bathroom": %ancla_to_bano ,
	"office": %ancla_to_oficina,
	"Yard": %ancla_to_patio
}

@onready var teleport : Dictionary[String, Teleport_area] = {
	"Kitchen": %teleport_cocina,
	"Lounge": %teleport_sala,
	"Bedroom": %teleport_cuarto,
	"bathroom": %teleport_bano,
	"office": %teleport_oficina,
	"Yard": %teleport_patio
}

func _ready() -> void:
	current_player = player.instantiate()
	spawn_point.add_child(current_player)
	current_player.current_area = current_timeline[0]
	GlobalData.current_time_change.connect(_change_cat_box_position)
	_stablish_teleport_to_new_area()
	_change_cat_box_position(GlobalData.current_time)

func _process(_delta: float) -> void:
	if CD: return
	if !GlobalData.loop_menu_can_show: return
	if Input.is_key_pressed(KEY_Z):
		CD = true
		var current_bool : bool = timeloop_control.visible
		timeloop_control.visible = !current_bool
		player_ui.visible = current_bool
		GlobalData.dialog_can_show = current_bool
		GlobalData.player_can_move = current_bool
		PLAYER.instance.animated_sprite_2d.play("iddle")
		await get_tree().create_timer(0.5).timeout
		CD = false
		pass
	#if Input.is_key_pressed(KEY_S):
		#Master.instance.change_scene(Master.instance.scenes.ending)


func change_timeloop_areas (old_area : String, new_area : String) -> void:
	var old_id : int = current_timeline.find(old_area) 
	current_timeline[old_id] = new_area
	backup_rooms.erase(new_area)
	backup_rooms.append(old_area)
	_stablish_teleport_to_new_area()
	timelineloop_update.emit()
	pass
	
	

func _stablish_teleport_to_new_area () -> void:
	var primero : String = current_timeline[0]
	var segundo : String = current_timeline[1]
	var tercero : String = current_timeline[2]
	teleport[primero].teleport_to = teleport_ancla[segundo]
	teleport[primero].next_area = segundo
	
	teleport[segundo].teleport_to = teleport_ancla[tercero]
	teleport[segundo].next_area = tercero
	
	teleport[tercero].teleport_to = teleport_ancla[primero]
	teleport[tercero].next_area = primero


func _change_cat_box_position (time : String) -> void:
	var far_position : Vector2 =  Vector2(825 , 1735)
	var patio_position : Vector2 =  Vector2(165 , 1735)
	
	match time:
		"Morning": 
			cat.position = patio_position
			box.position = far_position
		"Noon": 
			cat.position = far_position
			box.position = patio_position
		"Night": 
			cat.position = patio_position
			box.position = far_position
