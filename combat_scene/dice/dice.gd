class_name Dice
extends Node2D

@export var draggable_component : DraggableComponent
@export var dice_component : DiceComponent
@export var upgrade_cost : int = 10

var initial_position : Vector2
var inventory_index : int

func _ready() -> void:
	assert(draggable_component is DraggableComponent, "Draggable component not set!")
	draggable_component.drag_started.connect(_drag_started)
	draggable_component.drag_ended.connect(_drag_ended)

	assert(dice_component is DiceComponent, "Dice component not set!")

	dice_component.value_changed.connect(pop_in)
	draggable_component.drag_started.connect(pop_in)
	draggable_component.drag_ended.connect(pop_in)

func pop_in() -> void:
	# 1. Reset scale to zero so it's invisible at the start
	scale = Vector2.ZERO

	var tween = create_tween()

	# 2. "Pop" up to 1.2x size (The Overshoot)
	# Use TRANS_BACK and EASE_OUT for a natural springy feel
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.15)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)

	# 3. Settle back to normal 1.0x size
	tween.tween_property(self, "scale", Vector2.ONE, 0.1)

func _drag_started() -> void:
	initial_position = global_position


func _drag_ended() -> void:
	var dropped_successfully = false

	var overlapping_areas = draggable_component.get_overlapping_areas()

	for area in overlapping_areas:
		var parent = area.get_parent()
		if parent is DiceDroppableArea and parent.can_take_dice(self):
			parent.take_dice(self)
			dropped_successfully = true
			break

	if not dropped_successfully:
		global_position = initial_position
