extends Area2D

var speed =  500;

func _process(delta: float) -> void:
	global_position.y += (delta*speed)
