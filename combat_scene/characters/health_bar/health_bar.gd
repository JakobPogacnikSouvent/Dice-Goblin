extends ProgressBar

@export var character : Character

func _ready() -> void:
	max_value = character.max_hp
	character.hp_changed.connect(update)

	update()

func update() -> void:
	value = character.current_hp
