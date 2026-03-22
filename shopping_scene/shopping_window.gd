class_name ShoppingWindow
extends Area2D

@export var price_label : PriceLabel
@export var selected_action: GameData.ActionType

@export var dice_tray : DiceTray

@export var audio_player : AudioStreamPlayer

var loaded_action : BaseAction

const ATTACK_MAXXED = preload("uid://bkvfu2u8wwetr")
const REROLL_MAXXED = preload("uid://brscigvda708i")
const SHIELD_MAXXED = preload("uid://ofee717vkhuu")
const STEAL_MAXXED = preload("uid://ci8s4lsjl0w5r")

var buy_disabled := false

func _ready() -> void:
	load_action_into_window(selected_action)
	GameData.action_upgraded.connect(load_action_into_window.bind(selected_action))

func _on_mouse_entered() -> void:
	if buy_disabled:
		return
	# 2. Logic for the price label
	if GameData.action_levels[selected_action] < 6:
		price_label.display_price(loaded_action.level_up_price)

	# 3. Enlarge animation
	create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)\
		.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)

func _on_mouse_exited() -> void:
	# We usually want exited to run regardless to ensure
	# the button doesn't get "stuck" in the enlarged state.
	price_label.reset_display()
	create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)\
		.tween_property(self, "scale", Vector2.ONE, 0.1)

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		# Check for Left Mouse Button and verify it was a "press" (not a release)
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if GameData.action_levels[selected_action] >= 6:
				print("Already maxed")
				price_label.failed(PriceLabel.FailConditions.MAXXED)
			elif GameData.money < loaded_action.level_up_price:
				print("Insufficient funds!")
				price_label.failed(PriceLabel.FailConditions.PRICE)
			elif loaded_action != null and loaded_action.level_up_dice_requirement > dice_tray.get_max_dice_type():
				print("Insufficient dice levels")
				price_label.failed(price_label.get_condition_from_int(loaded_action.level_up_dice_requirement))
			else:
				GameData.money -= loaded_action.level_up_price
				audio_player.play()
				GameData.upgrade_action(selected_action)

func load_action_into_window(action: GameData.ActionType) -> void:
	disable_buy()
	# 1. Clear existing actions
	for child in self.get_children():
		if child is BaseAction:
			child.queue_free()

	loaded_action = null

	var current_level = GameData.action_levels[action]
	var level_index = current_level - 1
	var action_scenes_list = GameData.action_data[action]

	var scene_to_spawn: PackedScene

	# 2. Check if an upgrade exists
	if level_index < action_scenes_list.size():
		scene_to_spawn = action_scenes_list[level_index]
	else:
		# 3. If out of range, grab the correspondind "Maxxed" scene
		scene_to_spawn = _get_maxxed_scene(action)

	# 4. Instantiate the result
	if scene_to_spawn:
		var new_action = scene_to_spawn.instantiate()
		self.add_child(new_action)

		if new_action is BaseAction:
			loaded_action = new_action

	try_enable_buy()

func disable_buy() -> void:
	self.buy_disabled = true

func try_enable_buy() -> void:
	if GameData.action_levels[self.selected_action] < 6:
		self.buy_disabled = false

## Helper function to map ActionType to the Maxxed constants
func _get_maxxed_scene(action: GameData.ActionType) -> PackedScene:
	match action:
		GameData.ActionType.ATTACK: return ATTACK_MAXXED
		GameData.ActionType.STEAL:  return STEAL_MAXXED
		GameData.ActionType.SHIELD: return SHIELD_MAXXED
		GameData.ActionType.REROLL: return REROLL_MAXXED
	return null
