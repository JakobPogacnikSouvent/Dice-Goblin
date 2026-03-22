class_name DiceTray
extends Node2D

@export var spacing: float = 100.0    # Distance between dice
@export var bottom_margin: float = 45.0 # Pixels from the bottom of the screen

func spawn_dice(inventory: DiceInventory) -> void:
	for child in get_children():
		if child is Dice: child.queue_free()

	var dice_count = inventory.equipped_dice.size()
	if dice_count == 0: return

	var view_size = get_viewport_rect().size

	var total_width = (dice_count - 1) * spacing
	var start_x = (view_size.x / 2) - (total_width / 2)
	var y_pos = view_size.y - bottom_margin

	for i in range(dice_count):
		var dice_scene = inventory.equipped_dice[i]

		var dice_instance = dice_scene.instantiate() as Dice
		add_child(dice_instance)

		dice_instance.inventory_index = i

		var x_pos = start_x + (i * spacing)
		dice_instance.global_position = Vector2(x_pos, y_pos)

func roll_dice() -> void:
	for child in get_children():
		if child is Dice: child.dice_component.roll()

func get_max_dice_type() -> int:
	var max_type : int = 4
	for child in get_children():
		if child is Dice:
			max_type = max(max_type, child.dice_component.dice_type)

	return max_type
