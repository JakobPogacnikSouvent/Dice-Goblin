@abstract
class_name StatusEffect
extends Resource

var name : String
var amount : int

func _init() -> void:
	_setup_status_data()

@abstract func _setup_status_data() -> void

@abstract func start_of_turn_effect(effect_owner: Character, opponent: Character) -> void
@abstract func end_of_turn_effect(effect_owner: Character, opponent: Character) -> void
