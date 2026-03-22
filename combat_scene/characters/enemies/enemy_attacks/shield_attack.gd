class_name ShieldAttack
extends BaseEnemyAttack

@export var shield_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.gain_shield(shield_amount)
