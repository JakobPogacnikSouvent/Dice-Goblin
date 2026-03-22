class_name Attack4
extends BaseAction

const EXTRA_DAMAGE = 4
const RAGE_AMOUNT = 5

func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var damage = dice.dice_component.current_value + EXTRA_DAMAGE

	var rage_effect = RageStatusEffect.new()
	rage_effect.amount = RAGE_AMOUNT

	var already_raging = player.status_effects.has(rage_effect.name)
	player.deal_damage(enemy, damage)

	if not already_raging:
		player.add_status(rage_effect)

	dice.queue_free()
