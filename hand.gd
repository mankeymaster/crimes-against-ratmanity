extends Area2D

var collected = 0;
var size = 5;
var speed = 2000;
var y = 0;
var yd = 0;
var k1=1;
var k2=0.6;
var k3=2;
var bounds = Rect2(Vector2(0,100), Vector2(640, 480))

func _collect_tear(body: Node2D) -> void:
	if(collected < 5):
		collected += 1
	body.queue_free()
	
#Collect tear if coliding with a tear
func _ready() -> void:
	body_entered.connect(_collect_tear)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse_position = get_global_mouse_position()
	var direction = Vector2(0.0,0.0)
	var distance = Vector2(0.0,0.0)
	
	if(mouse_position != position && bounds.has_point(mouse_position)):
		direction = position.direction_to(mouse_position)
		distance =  abs(mouse_position - position)
		position += direction*(Vector2(clamp(1000,speed,distance.x),clamp(1000,speed,distance.y))*delta)
