extends Node
signal current_time_change(time : String)

# DATABASE FOR DIALOGS
var has_fish : bool = false
var has_number: bool = false

var has_key : bool = false
var has_clock_needle : bool = false

var long_hand_repaired : bool  = false
var use_key :  bool = false
var end : bool = false :
	set(value) : 
		end = value 
		await DialogueManager.dialogue_ended
		player_can_move = false
		end_game()


var player_can_move : bool = true

var dialog_can_show : bool = true
var dialog_is_active : bool = false

var loop_menu_can_show : bool = true
var loop_menu_is_active : bool = false
var room_counter : int = 0


var time_loop :  TIMELOOP = TIMELOOP.new()
var current_time: String :
	set (value):
		current_time_change.emit(value)
		current_time = value
		


func _ready() -> void:
	current_time = time_loop.morning
	#var viewport : Viewport = get_tree().get_root().get_viewport()
	#viewport.size = Vector2i(1280, 720) 
	DialogueManager.dialogue_started.connect(_dialog_started)
	DialogueManager.dialogue_ended.connect(_dialog_ended)

func _dialog_started(_res : DialogueResource) -> void:
	player_can_move = false
	dialog_is_active = true

func _dialog_ended(_res : DialogueResource) -> void:
	var  temporizador := get_tree().create_timer(0.5)
	player_can_move = true
	await temporizador.timeout
	dialog_is_active = false


func progress_loop_time () -> void: 
	var next_time : String = ""
	match current_time:
		time_loop.morning:
			next_time = time_loop.noon
		time_loop.noon:
			next_time = time_loop.night
		time_loop.night:
			next_time = time_loop.morning
	current_time = next_time

func end_game () -> void:
	Master.instance.change_scene(Master.instance.scenes.ending)



class TIMELOOP:
	var morning : String = "Morning"
	var noon : String = "Noon"
	var night : String = "Night"
