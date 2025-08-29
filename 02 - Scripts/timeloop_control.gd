extends Control

@export var gameplay_scene : Gameplay_scene

@onready var timeloop_panel: Panel = %timeloop_panel
@onready var backup_panel: Panel = %backup_panel


@onready var timeline_buttons : Array[Button] = [%"left-TL",%"center-TL",%"right-TL"]
@onready var backup_buttons : Array[Button] = [%"left-backup",%"center-backup",%"right-backup"]

var old_room : String
var new_room : String

func _ready() -> void:
	self.visibility_changed.connect(_activate_buttons)
	if gameplay_scene:
		_update_button_names()
		gameplay_scene.timelineloop_update.connect(_update_button_names)
	for each in timeline_buttons:
		each.pressed.connect(_open_backup_rooms.bind(each))
	for each in backup_buttons:
		each.pressed.connect(_backup_room_selected.bind(each))


func _update_button_names() -> void:
	for i : int in 3:
		timeline_buttons[i].text = gameplay_scene.current_timeline[i]
	for i : int in 3:
		backup_buttons[i].text = gameplay_scene.backup_rooms[i]

func _open_backup_rooms (button : Button) -> void: 
	for each in backup_buttons: 
		each.disabled = false
	for each in timeline_buttons: 
		each.disabled = true
	timeloop_panel.visible = false
	backup_panel.visible = true
	old_room = button.text
	
	
func _backup_room_selected (button : Button) -> void: 
	for each in backup_buttons: 
		each.disabled = true
	for each in timeline_buttons: 
		if PLAYER.instance.current_area == each.text:
			each.disabled = true
		else:
			each.disabled = false
	timeloop_panel.visible = true
	backup_panel.visible = false
	new_room = button.text
	_send_data_to_gameplay_scene()

func _send_data_to_gameplay_scene () -> void: 
	gameplay_scene.change_timeloop_areas (old_room,new_room )

func _activate_buttons() ->  void:
	for each in backup_buttons: 
		each.disabled = false
	for each in timeline_buttons: 
		if PLAYER.instance.current_area == each.text:
			each.disabled = true
		else:
			each.disabled = false
	
	
