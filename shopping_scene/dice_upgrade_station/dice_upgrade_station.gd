class_name DiceUpgradeStation
extends DiceDroppableArea

const D_4 = preload("uid://wuu0xrf0c63e")
const D_6 = preload("uid://dluvc746xco0w")
const D_8 = preload("uid://ch0xqby0cqk4u")
const D_10 = preload("uid://b71dpwa671fag")
const D_12 = preload("uid://d3gbfe76noix4")
const D_20 = preload("uid://dyxrvv3gcvt1c")

var pulse_tween: Tween

@export var price_label : PriceLabel

signal dice_upgraded

func can_take_dice(dice: Dice) -> bool:
	return true

func take_dice(dice: Dice) -> void:
	if dice.dice_component.dice_type >= 20:
		print("Dice already maxxed!")
		dice.position = dice.initial_position
		price_label.failed(PriceLabel.FailConditions.MAXXED)
	elif GameData.money < dice.upgrade_cost:
		print("Insufficient funds!")
		dice.position = dice.initial_position
		price_label.failed(PriceLabel.FailConditions.PRICE)
	else:
		GameData.money -= dice.upgrade_cost
		upgrade_dice(dice)


func upgrade_dice(dice: Dice) -> void:
	var upgraded_scene : PackedScene
	match dice.dice_component.dice_type:
		4:
			upgraded_scene = D_6
		6:
			upgraded_scene = D_8
		8:
			upgraded_scene = D_10
		10:
			upgraded_scene = D_12
		12:
			upgraded_scene = D_20
		_:
			pass

	$AudioStreamPlayer.play()
	GameData.dice_inventory.change_dice_at(dice.inventory_index, upgraded_scene)
	dice_upgraded.emit()


func _on_area_2d_area_entered(area: Area2D) -> void:
	var p = area.get_parent()
	if p is Dice and can_take_dice(p):
		if p.dice_component.dice_type >= 20:
			price_label.display_max()
		else:
			price_label.display_price(p.upgrade_cost)


func _on_area_2d_area_exited(area: Area2D) -> void:
	var p = area.get_parent()
	if p is Dice:
		price_label.dice_reset_display()


func start_pulse() -> void:
	# 1. If a pulse is already running, stop it first to avoid "speeding up"
	if pulse_tween and pulse_tween.is_running():
		return

	pulse_tween = create_tween().set_loops() # set_loops() makes it infinite

	# 2. Grow to 1.1x
	pulse_tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.5)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)

	# 3. Shrink back to 1.0x
	pulse_tween.tween_property(self, "scale", Vector2.ONE, 0.5)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)

func stop_pulse() -> void:
	if pulse_tween:
		pulse_tween.kill() # Stops the animation immediately

	# 4. Smoothly snap back to original size
	var reset_tween = create_tween()
	reset_tween.tween_property(self, "scale", Vector2.ONE, 0.1)
