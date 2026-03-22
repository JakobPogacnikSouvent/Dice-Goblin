extends CanvasLayer

@onready var rect = $ColorRect
@export var music_bus_name : String = "Music/Fade"

# Fade to Black + Fade Music OUT
func fade_out(duration: float = 1.0) -> Signal:
	rect.mouse_filter = Control.MOUSE_FILTER_STOP

	var bus_idx = AudioServer.get_bus_index(music_bus_name)
	var tween = create_tween().set_parallel(true)

	# 1. Screen to Black
	tween.tween_property(rect, "modulate:a", 1.0, duration)

	# 2. Music to Silent (-80dB)
	if bus_idx != -1:
		tween.tween_method(func(v): AudioServer.set_bus_volume_db(bus_idx, v), 0.0, -80.0, duration)

	return tween.finished

# Fade to Clear + Fade Music IN
func fade_in(duration: float = 1.0) -> Signal:
	var bus_idx = AudioServer.get_bus_index(music_bus_name)
	var tween = create_tween().set_parallel(true)

	# 1. Screen to Clear
	tween.tween_property(rect, "modulate:a", 0.0, duration)

	# 2. Music to Full (0.0dB)
	if bus_idx != -1:
		tween.tween_method(func(v): AudioServer.set_bus_volume_db(bus_idx, v), -80.0, 0.0, duration)

	tween.finished.connect(func(): rect.mouse_filter = Control.MOUSE_FILTER_IGNORE)
	return tween.finished
