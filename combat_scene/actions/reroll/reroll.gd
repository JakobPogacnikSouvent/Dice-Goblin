class_name Reroll
extends BaseAction

@export var max_rerolls := 1
var n_rerolls := 0:
	set(value):
		n_rerolls = value
		$Label2.text = _gen_label_text(n_rerolls)
		if n_rerolls > 0:
			$SocketSprite.show()
			$NumberSprite.show()
		else:
			$SocketSprite.hide()
			$NumberSprite.hide()

func _ready() -> void:
	super._ready()
	n_rerolls = max_rerolls

func can_take_dice(dice: Dice) -> bool:
	if n_rerolls == 0:
		return false
	else:
		return super.can_take_dice(dice)


func apply_effect(player: Character, enemy: Character, dice: Dice) -> void:
	if n_rerolls > 0:
		match GameData.action_levels[GameData.ActionType.REROLL]:
			1, 2:
				dice.dice_component.roll()
			3, 4:
				dice.dice_component.plus_4_reroll()
			5:
				dice.dice_component.guaranteed_better_reroll()
			_:
				dice.dice_component.max_value_reroll()
		n_rerolls -= 1
	dice.position = dice.initial_position

func _gen_label_text(n: int) -> String:
	match GameData.action_levels[GameData.ActionType.REROLL]:
		1, 2:
			return "Reroll (%d)" % n
		3, 4:
			return "Reroll (%d)\nAlways 4+" % n
		5:
			return "Reroll (%d)\nAlways X+" % n
		_:
			return "MAX (%d)" % n
