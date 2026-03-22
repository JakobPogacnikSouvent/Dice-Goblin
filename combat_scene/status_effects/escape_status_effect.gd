class_name EscapeStatusEffect
extends StatusEffect

func _setup_status_data() -> void:
	name = "Escape"

func start_of_turn_effect(effect_owner: Character, opponent: Character) -> void:
	amount -= 1

func end_of_turn_effect(effect_owner: Character, opponent: Character) -> void:
	pass
