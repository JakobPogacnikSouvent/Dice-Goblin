extends Label

func _ready() -> void:
	GameData.money_changed.connect(update)
	update()

func update() -> void:
	text = str(GameData.money)
