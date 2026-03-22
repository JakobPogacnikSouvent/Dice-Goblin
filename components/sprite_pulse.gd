extends Sprite2D

@export var max_scale := 1.05      # How big it gets (1.15 = 115%)
@export var pulse_duration := 2.0 # Time for one half of the pulse
@export var transition_type := Tween.TRANS_SINE

func _ready() -> void:
	start_auto_pulse()

func start_auto_pulse() -> void:
	# 1. Ensure we loop infinitely
	var tween = create_tween().set_loops()

	# 2. Transition to the enlarged scale
	# TRANS_SINE + EASE_IN_OUT creates the smooth "breathing" feel
	tween.tween_property(self, "scale", Vector2(max_scale, max_scale), pulse_duration)\
		.set_trans(transition_type)\
		.set_ease(Tween.EASE_IN_OUT)

	# 3. Transition back to the original scale
	tween.tween_property(self, "scale", Vector2.ONE, pulse_duration)\
		.set_trans(transition_type)\
		.set_ease(Tween.EASE_IN_OUT)
