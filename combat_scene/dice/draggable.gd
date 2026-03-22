class_name DraggableComponent
extends Area2D

@export var draggable_node: Node2D
var is_dragging := false

signal drag_started
signal drag_ended

func _ready() -> void:
	if not draggable_node:
		push_warning("No draggable node selected. Defaulting to parent.")
		draggable_node = get_parent() as Node2D

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_dragging = true
			get_viewport().set_input_as_handled()
			drag_started.emit()

func _input(event: InputEvent) -> void:
	# Check for Left Mouse Button Release anywhere on screen
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed and is_dragging:
			is_dragging = false
			drag_ended.emit()

func _process(_delta: float) -> void:
	if is_dragging and draggable_node:
		draggable_node.global_position = get_global_mouse_position()
