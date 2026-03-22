class_name DiceComponent
extends Node

"""
Implements dice logic.
"""

@export_enum("D4:4", "D6:6", "D8:8", "D10:10", "D12:12", "D20:20") var dice_type : int
var current_value : int:
	set(value):
		current_value = value
		value_changed.emit()

signal value_changed

func roll() -> void:
	current_value = gen_random_number()

func gen_random_number() -> int:
	var random_number = randi_range(1, dice_type)
	return random_number

func plus_4_reroll() -> void:
	var random_number = randi_range(4, dice_type)
	current_value = random_number

func guaranteed_better_reroll() -> void:
	var random_number = randi_range(current_value, dice_type)
	current_value = random_number

func max_value_reroll() -> void:
	current_value = dice_type
