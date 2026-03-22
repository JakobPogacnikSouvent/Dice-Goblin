class_name StealStatusEffect
extends StatusEffect

func _setup_status_data() -> void:
	name = "Steal"

func start_of_turn_effect(owner: Character, opponent: Character) -> void:
	pass

func end_of_turn_effect(owner: Character, opponent: Character) -> void:
	amount = 0
