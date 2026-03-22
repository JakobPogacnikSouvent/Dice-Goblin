class_name DamageAndDexAttack
extends BaseEnemyAttack

@export var damage_amount : int
@export var dex_amount : int

func apply_effect(player: Character, enemy: Character) -> void:
	enemy.deal_damage(player, damage_amount)

	var dex_effect = DexterityStatusEffect.new()
	dex_effect.amount = dex_amount

	enemy.add_status(dex_effect)
