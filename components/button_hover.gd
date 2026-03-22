extends TextureButton

@export var hover_scale := Vector2(1.1, 1.1)
@export var transition_time := 0.1
@export var pivot_to_center := true

var _original_scale : Vector2
var _tween : Tween

func _ready() -> void:
	_original_scale = scale

	# Automatically set the pivot to the center of the button
	if pivot_to_center:
		pivot_offset = size / 2

	# Connect the built-in signals
	mouse_entered.connect(_on_hover_start)
	mouse_exited.connect(_on_hover_end)
	button_down.connect(_on_pressed_down)
	button_up.connect(_on_hover_start) # Returns to hover scale when released

func _on_hover_start() -> void:
	_play_tween(hover_scale, Tween.TRANS_BACK)

func _on_hover_end() -> void:
	_play_tween(_original_scale, Tween.TRANS_SINE)

func _on_pressed_down() -> void:
	# Subtle "squish" when actually clicked
	_play_tween(Vector2(0.95, 0.95), Tween.TRANS_QUAD)

func _play_tween(new_scale: Vector2, trans: Tween.TransitionType) -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(self, "scale", new_scale, transition_time)\
		.set_trans(trans)\
		.set_ease(Tween.EASE_OUT)
