class_name PriceLabel
extends Control

@onready var d_4: TextureRect = $D4
@onready var d_6: TextureRect = $D6
@onready var d_8: TextureRect = $D8
@onready var d_10: TextureRect = $D10
@onready var d_12: TextureRect = $D12
@onready var max: TextureRect = $max

var _pulse_tween: Tween # Variable to track the active animation

enum FailConditions {
	PRICE,
	D4,
	D6,
	D8,
	D10,
	D12,
	MAXXED
}

func _ready() -> void:
	reset_display()

func display_price(n : int) -> void:
	self.show()
	$Label.text = str(n)

func display_max() -> void:
	max.show()
	self.show()

func reset_display() -> void:
	self.hide()
	stop_pulsing()
	_hide_all_dice()

func dice_reset_display() -> void:
	if $PulseReset.is_stopped():
		reset_display()
	else:
		await $PulseReset.timeout
		reset_display()

func failed(condition: FailConditions) -> void:
	# 1. Always stop any previous pulsing before starting a new one
	stop_pulsing()

	self.show()
	_hide_all_dice()

	var target_rect = _get_rect_for_condition(condition)
	if target_rect:
		target_rect.show()

	_start_pulse(self)
	$AudioStreamPlayer.play()
	$PulseReset.start()

func stop_pulsing() -> void:
	# 2. Kill the tween if it exists and is running
	if _pulse_tween and _pulse_tween.is_valid():
		_pulse_tween.kill()

	# 3. Reset all possible targets to their normal scale
	var icons = [d_4, d_6, d_8, d_10, d_12, self]
	for node in icons:
		node.scale = Vector2.ONE

func _start_pulse(node: Control) -> void:
	node.pivot_offset = node.size / 2

	# 4. Store the tween in our variable
	_pulse_tween = create_tween().set_loops()
	_pulse_tween.tween_property(node, "scale", Vector2(1.2, 1.2), 0.4).set_trans(Tween.TRANS_SINE)
	_pulse_tween.tween_property(node, "scale", Vector2.ONE, 0.4).set_trans(Tween.TRANS_SINE)

func _hide_all_dice() -> void:
	for rect in [d_4, d_6, d_8, d_10, d_12, max]:
		rect.hide()

func _get_rect_for_condition(condition: FailConditions) -> TextureRect:
	match condition:
		FailConditions.D4: return d_4
		FailConditions.D6: return d_6
		FailConditions.D8: return d_8
		FailConditions.D10: return d_10
		FailConditions.D12: return d_12
		FailConditions.MAXXED: return max
		_: return null


func get_condition_from_int(n: int) -> FailConditions:
	match n:
		6:
			return FailConditions.D4
		8:
			return FailConditions.D6
		10:
			return FailConditions.D8
		12:
			return FailConditions.D10
		20:
			return FailConditions.D12
		_:
			return FailConditions.PRICE

func _on_pulse_reset_timeout() -> void:
	stop_pulsing()
	_hide_all_dice()
