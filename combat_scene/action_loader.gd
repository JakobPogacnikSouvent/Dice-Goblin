class_name ActionLoader
extends Node2D

@export var action_to_load : GameData.ActionType
@export var combat_manager : CombatManager

func _ready() -> void:
	assert(action_to_load != null, "No action selected in loader!")
	load_action()

	assert(combat_manager is CombatManager, "No combat manager selected!")

func load_action() -> void:
	for child in self.get_children():
		if child is BaseAction:
			child.queue_free()

	var current_level = GameData.action_levels[action_to_load]
	var level_index = current_level - 1
	var action_scenes_list = GameData.action_data[action_to_load]

	if level_index < action_scenes_list.size():
		var new_action = action_scenes_list[level_index].instantiate() as BaseAction
		self.add_child(new_action)
		new_action.combat_manager = self.combat_manager
	else:
		push_error("Action index out of range.")
