class_name Shield1
extends BaseAction


func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	player.gain_shield(dice.dice_component.current_value)
	dice.queue_free()
