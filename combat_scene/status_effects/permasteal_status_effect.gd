class_name PermaStealStatusEffect
extends StatusEffect

func _setup_status_data() -> void:
	name = "PermaSteal"

func start_of_turn_effect(owner: Character, opponent: Character) -> void:
	var steal_effect = StealStatusEffect.new()
	steal_effect.amount = self.amount

	owner.add_status(steal_effect)

func end_of_turn_effect(owner: Character, opponent: Character) -> void:
	pass
