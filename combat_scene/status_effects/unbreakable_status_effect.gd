class_name UnbreakableStatusEffect
extends StatusEffect

func _setup_status_data() -> void:
	name = "Unbreakable"

func start_of_turn_effect(effect_owner: Character, opponent: Character) -> void:
	pass

func end_of_turn_effect(effect_owner: Character, opponent: Character) -> void:
	pass
