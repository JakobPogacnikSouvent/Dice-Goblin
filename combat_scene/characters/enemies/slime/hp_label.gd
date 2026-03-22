extends Label

@export var character : Character

func _ready() -> void:
	character.hp_changed.connect(update)

func update() -> void:
	text = str(character.current_hp)
