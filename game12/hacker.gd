extends Actor

const SPEED = 300.0

var start_y: float
var top_y: float = 100.0

func _ready() -> void:
	start_y = position.y

func _physics_process(delta):
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		position.y = move_toward(position.y, top_y, SPEED * delta)
	else:
		position.y = move_toward(position.y, start_y, SPEED * delta)
