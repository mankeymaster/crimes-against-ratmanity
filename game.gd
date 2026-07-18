extends Node2D

var started = false
var time: float = 10.0
var timeElapsed: float = 0.0
var goal = 0
var difficulty = 0

func _update_tear_value(collected: int) -> void:
	var bar = get_node("collectedTears")
	bar.value += collected

func update_timer(timeElapsed: float) -> void:
	var bar = get_node("collectedTears")
	var timer = get_node("timer")
	var seconds = int(time - timeElapsed) % 60
	if seconds > 0:
		timer.text = "%02d" % seconds
	else:
		timer.text = "00"

func start_game(difficulty) -> void:
	started = true
	timeElapsed = 0.0
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	goal = int(clamp(0.2 * difficulty, 10, 20))
	var bar = get_node("collectedTears")
	bar.max_value = goal
	JavaScriptBridge.eval("window.parent.postMessage({op: \"started\"});")

func game_end() -> void:
	var bar = get_node("collectedTears")
	var timer = get_node("timer")
	if(bar.value >= goal):
		timer.text = "VICTORY"
		JavaScriptBridge.eval("window.parent.postMessage({op: \"done\", win: true});")
		get_tree().reload_current_scene()
	else:
		timer.text = "LOSS"
		JavaScriptBridge.eval("window.parent.postMessage({op: \"done\", win: false});")
		get_tree().reload_current_scene()

func _ready() -> void:
	get_node("handBox").tear_collected.connect(_update_tear_value)
	JavaScriptBridge.eval("window.parent.postMessage({op: \"ready\"});")

func _process(delta: float) -> void:
	if (OS.has_feature("standalone")):
		difficulty = JavaScriptBridge.eval("window.lcolonqJamStart || -1.0")
	else:
		difficulty = 15
	if !started &&  difficulty > 0.0:
		start_game(difficulty)
	elif started:
		timeElapsed += delta
		update_timer(timeElapsed)
		if(timeElapsed >= time):
			game_end()
	else:
		pass
