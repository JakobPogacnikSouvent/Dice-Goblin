class_name ShoppingManager
extends Node2D

@export var steal_window : ShoppingWindow
@export var attack_window : ShoppingWindow
@export var shield_window : ShoppingWindow
@export var reroll_window : ShoppingWindow

func _ready() -> void:
	SceneFader.fade_in(0.5)

	$DiceTray.spawn_dice(GameData.dice_inventory)
	$DiceUpgradeStation.dice_upgraded.connect($DiceTray.spawn_dice.bind(GameData.dice_inventory))

	$DiceUpgradeStation.dice_upgraded.connect(_connect_dice)
	_connect_dice()



func _on_button_pressed() -> void:
	await SceneFader.fade_out(0.5)
	get_tree().change_scene_to_file("res://combat_scene/combat_scene.tscn")

func _connect_dice() -> void:
	for child in $DiceTray.get_children():
		if child is Dice:
			child.draggable_component.drag_started.connect($DiceUpgradeStation.start_pulse)
			child.draggable_component.drag_ended.connect($DiceUpgradeStation.stop_pulse)

			for w in [steal_window, attack_window, shield_window, reroll_window]:
				child.draggable_component.drag_started.connect(w.disable_buy)
				child.draggable_component.drag_ended.connect(w.try_enable_buy)
