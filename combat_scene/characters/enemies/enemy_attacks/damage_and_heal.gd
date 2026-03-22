class_name DamageAndHealAttack
extends BaseEnemyAttack

@export var damage_amount : int
@export var heal_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.deal_damage(player, damage_amount)

	enemy.current_hp += heal_amount
