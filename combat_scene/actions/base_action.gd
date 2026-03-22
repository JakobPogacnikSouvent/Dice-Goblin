@abstract
class_name BaseAction
extends DiceDroppableArea

@export var combat_manager : CombatManager
@export_enum("D4:4", "D6:6", "D8:8", "D10:10", "D12:12", "D20:20") var min_input_dice_type : int

@export var level_up_price : int
@export_enum("D4:4", "D6:6", "D8:8", "D10:10", "D12:12", "D20:20") var level_up_dice_requirement : int


@export var audio_player : AudioStreamPlayer
@export var particles : GPUParticles2D

#@abstract func can_take_dice(dice: Dice) -> bool
#@abstract func take_dice(dice: Dice) -> void
@abstract func apply_effect(player: Player, enemy: Enemy, dice: Dice) -> void

func _ready() -> void:
	$Area2D.area_entered.connect(_on_area_entered)
	$Area2D.area_exited.connect(_on_area_exited)

func _on_area_entered(area: Area2D) -> void:
	var p = area.get_parent()
	if p is Dice and can_take_dice(p):
		create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)\
			.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)

func _on_area_exited(area: Area2D) -> void:
	var p = area.get_parent()
	if p is Dice:
		create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)\
			.tween_property(self, "scale", Vector2.ONE, 0.1)

func can_take_dice(dice: Dice) -> bool:
	#return dice.dice_component.dice_type >= min_input_dice_type and combat_manager != null
	return combat_manager != null

func take_dice(dice: Dice) -> void:
	if audio_player != null:
		$AudioStreamPlayer.pitch_scale = randf_range(0.9, 1.1)
		$AudioStreamPlayer.play()
	else:
		push_warning("No audio player selected.")

	if particles != null:
		$GPUParticles2D.emitting = true
	else:
		push_warning("No particles selected.")

	apply_effect(combat_manager.player, combat_manager.enemy, dice)
