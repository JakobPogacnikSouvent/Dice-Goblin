class_name DamageAttack
extends BaseEnemyAttack

@export var damage_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.deal_damage(player, damage_amount)
