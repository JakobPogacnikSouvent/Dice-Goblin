class_name BerserkStatusEffect
extends StatusEffect

func _setup_status_data() -> void:
	name = "Berserk"

func start_of_turn_effect(effect_owner: Character, opponent: Character) -> void:
	pass

func end_of_turn_effect(effect_owner: Character, opponent: Character) -> void:
	amount = 0
