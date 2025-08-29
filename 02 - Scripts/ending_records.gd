extends CanvasLayer


@onready var counter: Label = %counter


func _ready() -> void:
	counter.text = str(GlobalData.room_counter)
