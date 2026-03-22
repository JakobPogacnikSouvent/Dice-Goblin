class_name Attack6
extends BaseAction

const EXTRA_DAMAGE = 4

func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var damage = dice.dice_component.current_value + EXTRA_DAMAGE

	var berserk_effect = BerserkStatusEffect.new()
	berserk_effect.amount = 1

	var already_raging = player.status_effects.has(berserk_effect.name)

	var piercing_effect = PiercingStatusEffect.new()
	piercing_effect.amount = 1

	player.add_status(piercing_effect)
	player.deal_damage(enemy, damage)

	if not already_raging:
		player.add_status(berserk_effect)

	dice.queue_free()
