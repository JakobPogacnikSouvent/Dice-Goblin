extends Node2D

func _ready() -> void:
	SceneFader.fade_in(0.5)

func _on_texture_button_pressed() -> void:
	GameData.player_hp = 0 # Reset player hp
	GameData.game_level = 1
	GameData.money = 0

	GameData.action_levels[GameData.ActionType.ATTACK] = 1
	GameData.action_levels[GameData.ActionType.SHIELD] = 1
	GameData.action_levels[GameData.ActionType.STEAL] = 1
	GameData.action_levels[GameData.ActionType.REROLL] = 1
	GameData.dice_inventory = DiceInventory.new().initialize()

	await SceneFader.fade_out(0.5)
	get_tree().change_scene_to_file("res://combat_scene/combat_scene.tscn")


func _on_texture_button_2_pressed() -> void:

	# 1. Show the menu
	PauseMenu.show()

	# 2. Pause the game so settings are safe to change
	get_tree().paused = true

	# 3. Optional: Make the mouse visible if it was hidden
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
