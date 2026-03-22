class_name Shield2
extends BaseAction

const EXTRA_SHIELD = 2


func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var shield_value = dice.dice_component.current_value + EXTRA_SHIELD
	player.gain_shield(shield_value)
	dice.queue_free()
