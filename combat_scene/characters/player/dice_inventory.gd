class_name DiceInventory
extends Resource

const INVENTORY_SLOTS: int = 4

@export var equipped_dice: Array[PackedScene] = []

func initialize() -> DiceInventory:
	equipped_dice.clear()
	var d4_scene = load("res://combat_scene/dice/d4.tscn")

	for i in range(4):
		equipped_dice.append(d4_scene)

	return self

func is_full() -> bool:
	return equipped_dice.size() >= INVENTORY_SLOTS

func add_dice(dice_scene: PackedScene) -> void:
	equipped_dice.append(dice_scene)

func remove_dice_at(index: int) -> void:
	equipped_dice.remove_at(index)

func remove_dice_type(dice_scene: PackedScene) -> void:
	equipped_dice.erase(dice_scene)

func change_dice_at(index: int, new_dice_scene: PackedScene) -> void:
	equipped_dice[index] = new_dice_scene

func clear_inventory() -> void:
	equipped_dice.clear()
