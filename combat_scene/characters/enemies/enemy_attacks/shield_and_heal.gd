class_name ShieldAndHealAttack
extends BaseEnemyAttack

@export var shield_amount : int
@export var heal_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.gain_shield(shield_amount)
	enemy.current_hp += heal_amount
