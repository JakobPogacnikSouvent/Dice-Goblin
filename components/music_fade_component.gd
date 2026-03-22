extends AudioStreamPlayer

func _ready() -> void:
	#fade_in_music()
	self.play()

func fade_in_music():
	var bus_index = AudioServer.get_bus_index("Music/Fade")
	AudioServer.set_bus_volume_db(bus_index, -80.0)

	var tween = create_tween()
	tween.tween_method(set_bus_volume, -80.0, 0.0, 1.5)

func set_bus_volume(value: float):
	var bus_index = AudioServer.get_bus_index("Music/Fade")
	AudioServer.set_bus_volume_db(bus_index, value)
