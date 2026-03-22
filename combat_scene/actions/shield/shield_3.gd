class_name Shield3
extends BaseAction

const EXTRA_SHIELD = 2
const DEXTERITY_AMOUNT = 5



func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var shield_value = dice.dice_component.current_value + EXTRA_SHIELD

	var dex_effect = DexterityStatusEffect.new()
	dex_effect.amount = DEXTERITY_AMOUNT

	var already_dex = player.status_effects.has(dex_effect.name)
	player.gain_shield(shield_value)

	if not already_dex:
		player.add_status(dex_effect)

	dice.queue_free()
