class_name Attack5
extends BaseAction

const EXTRA_DAMAGE = 4

func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var damage = dice.dice_component.current_value + EXTRA_DAMAGE

	var berserk_effect = BerserkStatusEffect.new()
	berserk_effect.amount = 1

	var already_berserked = player.status_effects.has(berserk_effect.name)
	player.deal_damage(enemy, damage)

	if not already_berserked:
		player.add_status(berserk_effect)

	dice.queue_free()
