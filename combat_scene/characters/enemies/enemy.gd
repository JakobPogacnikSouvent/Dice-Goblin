class_name Enemy
extends Character

@export var attack_list : Array[BaseEnemyAttack]
var next_attack : BaseEnemyAttack

func _ready() -> void:
	super()
	assert(len(attack_list) > 0, "Enemy has no attacks!")

func choose_next_attack() -> void:
	next_attack = attack_list.pick_random()

func use_attack(player: Character) -> void:
	next_attack.apply_effect(player, self)
