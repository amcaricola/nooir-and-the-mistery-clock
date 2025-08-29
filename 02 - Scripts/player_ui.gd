extends Control
class_name  Player_UI

@onready var time_label: Label = %Label


func _ready() -> void:
	GlobalData.current_time_change.connect(_change_label)
	time_label.text = GlobalData.current_time

func _change_label(new_value : String) -> void : 
	time_label.text = new_value
	pass
