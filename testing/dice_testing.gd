extends Node2D

func _on_button_pressed() -> void:
	$D4.dice_component.roll()
	$D6.dice_component.roll()
	#$D8.roll()
	#$D10.roll()
	#$D12.roll()
	#$D20.roll()
