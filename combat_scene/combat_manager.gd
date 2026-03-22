class_name CombatManager
extends Node2D

@export var player : Player
@export var enemy : Enemy
var enemy_alive := true

@export var dice_tray : DiceTray

@export var player_hp_bar : HpBar
@export var enemy_hp_bar : HpBar

@export var attack_indicator : AttackIndicator

func _ready() -> void:
	SceneFader.fade_in(0.5)

	$RestButton.hide()

	start_turn()

	player_hp_bar.character = player
	player.hp_changed.connect(player_hp_bar.update)
	player.shield_changed.connect(player_hp_bar.update)
	player.status_changed.connect(player_hp_bar.update)
	player_hp_bar.update()

	enemy_hp_bar.character = enemy
	enemy.hp_changed.connect(enemy_hp_bar.update)
	enemy.shield_changed.connect(enemy_hp_bar.update)
	enemy.status_changed.connect(enemy_hp_bar.update)
	enemy_hp_bar.update()

	player.character_died.connect(player_defeat)
	enemy.character_died.connect(player_victory)

	player.player_escaped.connect(player_escape)

func player_victory() -> void:
	if GameData.game_level <= 3:
		GameData.game_level += 1
		enemy.hide()
		attack_indicator.hide()
		enemy_hp_bar.hide()
		$RestButton.show()
	else:

		await SceneFader.fade_out(0.5)
		get_tree().change_scene_to_file("res://victory_screen/victory_screen.tscn")

func player_defeat() -> void:

	await SceneFader.fade_out(0.5)
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")

func player_escape() -> void:
	GameData.player_hp = player.current_hp

	await SceneFader.fade_out(0.5)
	get_tree().change_scene_to_file("res://shopping_scene/shopping_scene.tscn")


func start_turn() -> void:
	# Player start of turn effects
	_process_status_effects(player, enemy, true)
	_update_escape()
	player.reset_shield()

	enemy.choose_next_attack()
	attack_indicator.display(enemy.next_attack)
	dice_tray.spawn_dice(GameData.dice_inventory)
	dice_tray.roll_dice()

func end_turn() -> void:
	# Player end turn effects
	_process_status_effects(player, enemy, false)

	# Enemy start turn effects
	_process_status_effects(enemy, player, true)
	enemy.reset_shield()

	enemy.use_attack(player)
	attack_indicator.reset_display()

	# Enemy end turn effects
	_process_status_effects(enemy, player, false)

	start_turn()


func _on_end_turn_button_pressed() -> void:
	end_turn()

func _process_status_effects(effect_owner: Character, opponent: Character, start_turn_effect: bool) -> void:
	# start_turn == true executes start of turn effect
	# start_turn == false executes end of turn effect
	var expired_effects: Array[String] = []

	for effect_id in effect_owner.status_effects:
		var effect = effect_owner.status_effects[effect_id]

		if start_turn_effect:
			effect.start_of_turn_effect(effect_owner, opponent)
		else:
			effect.end_of_turn_effect(effect_owner, opponent)

		if effect.amount <= 0:
			expired_effects.append(effect_id)

	for effect_id in expired_effects:
		effect_owner.remove_status(effect_id)

func _update_escape() -> void:
	$CountownTimer.visible = player.status_effects.has("Escape")
	if player.status_effects.has("Escape"):
		$CountownTimer/Label2.text = str(player.status_effects["Escape"].amount)

func _on_button_2_pressed() -> void:
	var escape_effect = EscapeStatusEffect.new()
	escape_effect.amount = 3

	player.add_status(escape_effect)

	$TextureButton2.hide()
	_update_escape()


func _on_rest_button_pressed() -> void:
	GameData.player_hp = 0

	await SceneFader.fade_out(0.5)
	get_tree().change_scene_to_file("res://shopping_scene/shopping_scene.tscn")
