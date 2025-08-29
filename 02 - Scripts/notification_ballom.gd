extends Control
class_name  Notification_balloon

@export_multiline var text_for_label : String
@onready var parent : Node = self.get_parent()
@onready var label: Label = %Label

var is_player_inside : bool = false

func _ready() -> void:
	DialogueManager.dialogue_started.connect(_hide_after_dialog)
	DialogueManager.dialogue_ended.connect(_show_after_dialog)
	
	if parent is Teleport_area || parent is Interactable_object:
		parent.player_is_in.connect(_show_box)
		parent.player_is_out.connect(_hide_box)
		self.global_position.x = parent.global_position.x
		self.global_position.y = parent.global_position.y - 25
	label.text = text_for_label


func _show_after_dialog(_res : DialogueResource) -> void : 
	if is_player_inside:
		self.visible = true


func _hide_after_dialog(_res : DialogueResource) -> void : 
	self.visible = false


func _show_box() -> void :
	is_player_inside = true 
	self.visible = true
	
func _hide_box() -> void: 
	is_player_inside = false
	self.visible = false
