class_name Steal
extends BaseAction

@export var extra_steal : int

func apply_effect(player: Player, enemy: Enemy, dice: Dice) -> void:
	var steal_amount = dice.dice_component.current_value + extra_steal

	var steal_effect := StealStatusEffect.new()
	steal_effect.amount = steal_amount

	var permasteal_effect := PermaStealStatusEffect.new()
	match GameData.action_levels[GameData.ActionType.STEAL]:
		3,4:
			permasteal_effect.amount = 1
		5:
			permasteal_effect.amount = dice.dice_component.current_value / 2
		6:
			permasteal_effect.amount = dice.dice_component.current_value

	player.add_status(steal_effect)

	if permasteal_effect.amount > 0:
		player.add_status(permasteal_effect)
	dice.queue_free()
