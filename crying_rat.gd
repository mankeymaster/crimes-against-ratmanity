extends Sprite2D

var move_direction = true
var left_bound = 0
var right_bound = 640
var texture_size: Vector2 = texture.get_size()*scale
var spawnable_tears = 5

var max_tears = 1
const tear_scene = preload("res://tear.tscn")
var tear_count = 0

func _on_projectile_exited():
	tear_count-=1
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawn_tear():
	var tear = tear_scene.instantiate()
	get_parent().add_child(tear)
	tear.global_position = global_position
	tear.linear_velocity = Vector2(-1.0,-1.0)*100;
	tear_count += 1
	tear.tree_exited.connect(_on_projectile_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(int(get_parent().timeElapsed)%5 == 0):
		if(tear_count < max_tears):
			spawn_tear()
			
