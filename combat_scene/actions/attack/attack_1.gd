class_name Attack1
extends BaseAction

func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	player.deal_damage(enemy, dice.dice_component.current_value)
	dice.queue_free()
