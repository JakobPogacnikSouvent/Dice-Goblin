class_name Shield6
extends BaseAction

const EXTRA_SHIELD = 4


func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var shield_value = dice.dice_component.current_value + EXTRA_SHIELD

	var immovable_effect = ImmovableStatusEffect.new()
	immovable_effect.amount = 1

	var already_immovable = player.status_effects.has(immovable_effect.name)
	player.gain_shield(shield_value)

	if not already_immovable:
		player.add_status(immovable_effect)

	var unbreakable_effect = UnbreakableStatusEffect.new()
	unbreakable_effect.amount = 1

	player.add_status(unbreakable_effect)

	dice.queue_free()
