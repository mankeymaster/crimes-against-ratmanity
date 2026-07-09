extends Node2D

var time: float = 20.0
var timeElapsed: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timeElapsed = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timeElapsed += delta
	if(timeElapsed >= time):
		get_tree().change_scene_to_file("res://end_game.tscn")
