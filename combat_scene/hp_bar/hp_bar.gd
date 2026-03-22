class_name HpBar
extends Control

var character : Character

@export var dex_indicator : TextureRect
@export var rage_indicator : TextureRect
@export var berserk_indicator : TextureRect
@export var immovable_indicator : TextureRect
@export var unbreakable_indicator : TextureRect
@export var steal_indicator : TextureRect

func update() -> void:
	$HPProgressBar.max_value = character.max_hp
	$HPProgressBar.value = character.current_hp

	$HPProgressBar/Label.text = str(character.current_hp)

	if character.shield > 0:
		$ShieldProgressBar2.show()
		$ShieldProgressBar2/Label.text = str(character.shield)
	else:
		$ShieldProgressBar2.hide()

	if dex_indicator != null:
		dex_indicator.visible = character.status_effects.has("Dexterity")

		if character.status_effects.has("Dexterity"):
			dex_indicator.get_node("Label").text = str(character.status_effects["Dexterity"].amount)

	if rage_indicator != null:
		rage_indicator.visible = character.status_effects.has("Rage")

		if character.status_effects.has("Rage"):
			rage_indicator.get_node("Label").text = str(character.status_effects["Rage"].amount)

	if berserk_indicator != null:
		berserk_indicator.visible = character.status_effects.has("Berserk")

	if immovable_indicator != null:
		immovable_indicator.visible = character.status_effects.has("Immovable")

	if unbreakable_indicator != null:
		unbreakable_indicator.visible = character.status_effects.has("Unbreakable")

	if steal_indicator != null:
		steal_indicator.visible = character.status_effects.has("Steal")

		if character.status_effects.has("Steal"):
			steal_indicator.get_node("Label").text = str(character.status_effects["Steal"].amount)
