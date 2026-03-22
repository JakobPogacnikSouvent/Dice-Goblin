class_name ShieldAndDamageAttack
extends BaseEnemyAttack

@export var shield_amount : int
@export var damage_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.deal_damage(player, damage_amount)
	enemy.gain_shield(shield_amount)
