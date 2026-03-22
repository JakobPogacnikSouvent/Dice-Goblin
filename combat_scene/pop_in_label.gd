extends Label

func _set(property: StringName, value: Variant) -> bool:
	if property == &"text":
		# Only pop if the text is actually different
		if text != str(value):
			text = str(value)
			_pop_parent()
		return true # Tell Godot we handled this property
	return false

func _pop_parent() -> void:
	var tw = create_tween()
	tw.tween_property(self, "scale", Vector2(1.2, 1.2), 0.1).set_trans(Tween.TRANS_BACK)
	tw.tween_property(self, "scale", Vector2.ONE, 0.1)
