extends ColorRect

@export var buffTime : Timer
@export var stopWatch : Timer
@export var lab : Label
@export var chance : float = 5
@export var buffer : int = 1
enum{PAUSED, BUFFER, RED, GREEN}
var state : int = 0

func _physics_process(delta: float) -> void:
	if state == RED:
		if randf() > 1 - chance/60:
			enterGreen()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		executeInput()
	if event is InputEventKey and event.is_pressed():
		executeInput()
	if event is InputEventJoypadButton and event.is_pressed():
		executeInput()

func executeInput():
	if state == PAUSED:
		enterBuffer()
	elif state == GREEN:
		enterPaused()

func enterPaused() -> void:
	state = PAUSED
	color = Color("4444ffff")
	var t = 10 - stopWatch.time_left
	lab.text = "Seconds : " + str(t) + "\nFrames : " + str(int(ceil(t*60)))
	stopWatch.stop()

func enterBuffer() -> void:
	state = BUFFER
	color = Color("ff4444ff")
	buffTime.start()

func enterRed() -> void:
	state = RED
	buffTime.stop()

func enterGreen() -> void:
	state = GREEN
	color = Color("44ff44ff")
	stopWatch.start()
