class_name AttackIndicator
extends Node2D

func _ready() -> void:
	reset_display()

func display(attack: BaseEnemyAttack) -> void:
	$Sprite2D.texture = attack.texture
	$Label.text = str(attack.display_number)

func reset_display() -> void:
	$Sprite2D.texture = null
	$Label.text = ""
