class_name Player
extends Character

@export var dice_inventory : DiceInventory

signal player_escaped

func _ready() -> void:
	# TODO: Better checking here
	if GameData.player_hp != 0:
		current_hp = GameData.player_hp
	else:
		current_hp = max_hp


func remove_status(status_name: String) -> void:
	if status_effects.has(status_name):
		if status_name == "Escape":
			player_escaped.emit()
		status_effects.erase(status_name)

	status_changed.emit()
