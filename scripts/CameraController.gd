extends Camera2D

@export var pan_speed: float = 800.0   # скорость движения
@export var zoom_step: float = 0.1     # шаг зума колесом
@export var zoom_min: float = 0.3
@export var zoom_max: float = 3.0

func _process(delta: float) -> void:
	var move := Vector2.ZERO
	if Input.is_action_pressed("ui_left"):  move.x -= 1
	if Input.is_action_pressed("ui_right"): move.x += 1
	if Input.is_action_pressed("ui_up"):    move.y -= 1
	if Input.is_action_pressed("ui_down"):  move.y += 1

	if move != Vector2.ZERO:
		position += move.normalized() * pan_speed * delta

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom = Vector2.ONE * clamp(zoom.x - zoom_step, zoom_min, zoom_max)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom = Vector2.ONE * clamp(zoom.x + zoom_step, zoom_min, zoom_max)
