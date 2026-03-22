class_name HoverComponent
extends Node

@export var target_node : Node2D
@export var hover_area : Area2D
@export var hover_scale := Vector2(1.1, 1.1)
@export var transition_time := 0.15

var _original_scale : Vector2
var _tween : Tween

func _ready() -> void:
	if not target_node:
		target_node = get_parent() as Node2D # Default to parent if not set

	_original_scale = target_node.scale

	# Connect to parent's signals if it's an Area2D
	if hover_area.has_signal("mouse_entered"):
		hover_area.mouse_entered.connect(_on_hover_start)
		hover_area.mouse_exited.connect(_on_hover_end)

func _on_hover_start() -> void:
	_play_tween(hover_scale, Tween.TRANS_BACK)
	target_node.z_index += 1

func _on_hover_end() -> void:
	_play_tween(_original_scale, Tween.TRANS_SINE)
	target_node.z_index -= 1

func _play_tween(new_scale: Vector2, trans: Tween.TransitionType) -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(target_node, "scale", new_scale, transition_time)\
		.set_trans(trans)\
		.set_ease(Tween.EASE_OUT)
