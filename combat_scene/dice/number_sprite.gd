extends AnimatedSprite2D

@export var dice_component : DiceComponent

func _ready() -> void:
	if dice_component == null:
		push_warning("Dice component not set, defaulting to parent.")
		dice_component = get_parent() as DiceComponent

	assert(dice_component is DiceComponent, "Parent dice not set!")
	dice_component.value_changed.connect(update)

	display_number(dice_component.dice_type)

func update() -> void:
	display_number(dice_component.current_value)

func display_number(n : int) -> void:
	self.frame = n - 1
