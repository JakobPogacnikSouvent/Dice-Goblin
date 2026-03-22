class_name Attack2
extends BaseAction

const EXTRA_DAMAGE = 2

func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	var damage = dice.dice_component.current_value + EXTRA_DAMAGE
	player.deal_damage(enemy, damage)
	dice.queue_free()
