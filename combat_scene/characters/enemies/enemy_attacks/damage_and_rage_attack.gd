class_name DamageAndRageAttack
extends BaseEnemyAttack

@export var damage_amount : int
@export var rage_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.deal_damage(player, damage_amount)

	var rage_effect = RageStatusEffect.new()
	rage_effect.amount = rage_amount

	enemy.add_status(rage_effect)
