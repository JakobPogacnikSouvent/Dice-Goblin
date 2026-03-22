@abstract
class_name BaseEnemyAttack
extends Resource

@export var texture : Texture2D
@export var display_number : int

@abstract func apply_effect(player: Character, enemy: Character) -> void
