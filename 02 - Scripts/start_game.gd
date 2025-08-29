extends Control

@onready var size_1: Button = $"intro/size 1"
@onready var size_2: Button = $"intro/size 2"
@onready var size_3: Button = $"intro/size 3"

@onready var intro: Control = $intro
@onready var start: Button = $intro/start

@onready var instructions_1: Control = $"instructions 1"
@onready var next_i_1: Button = $"instructions 1/next i1"

@onready var instructions_2: Control = $"instructions 2"
@onready var next_i_2: Button = $"instructions 2/next i2"

@onready var instructions_3: Control = $"instructions 3"
@onready var play: Button = $"instructions 3/play"

func _ready() -> void:
	size_1.pressed.connect(_continue.bind(size_1))
	size_2.pressed.connect(_continue.bind(size_2))
	size_3.pressed.connect(_continue.bind(size_3))
	start.pressed.connect(_continue.bind(start))
	next_i_1.pressed.connect(_continue.bind(next_i_1))
	next_i_2.pressed.connect(_continue.bind(next_i_2))
	play.pressed.connect(_continue.bind(play))
	
func _continue(node : Button) -> void:
	match  node:
		start:
			intro.visible = false
			start.disabled = true
			instructions_1.visible = true
		next_i_1:
			instructions_1.visible = false
			next_i_1.disabled = true
			instructions_2.visible = true
		next_i_2:
			instructions_2.visible = false
			next_i_2.disabled = true
			instructions_3.visible = true
		play:
			play.disabled = true
			Master.instance.change_scene(Master.instance.scenes.gameplay)
		size_1:
			size_1.text = "in dev."
		size_2:
			size_2.text = "in dev."
		size_3:
			size_3.text = "in dev."
			
	Master.instance.sound.play()
