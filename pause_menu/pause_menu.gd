extends CanvasLayer

var tutorial_index := 1:
	set(value):
		tutorial_index = clampi(value, 1, 10)
		update_tutorials()

@onready var tutorial_1: TextureRect = $Tutorial1
@onready var tutorial_2: TextureRect = $Tutorial2
@onready var tutorial_3: TextureRect = $Tutorial3
@onready var tutorial_4: TextureRect = $Tutorial4
@onready var tutorial_5: TextureRect = $Tutorial5
@onready var tutorial_6: TextureRect = $Tutorial6
@onready var tutorial_7: TextureRect = $Tutorial7
@onready var tutorial_8: TextureRect = $Tutorial8
@onready var tutorial_9: TextureRect = $Tutorial9
@onready var tutorial_10: TextureRect = $Tutorial10

@onready var tutorial_array = [
	tutorial_1,
	tutorial_2,
	tutorial_3,
	tutorial_4,
	tutorial_5,
	tutorial_6,
	tutorial_7,
	tutorial_8,
	tutorial_9,
	tutorial_10
]

func update_tutorials() -> void:
	# Loop through the entire array
	for i in range(tutorial_array.size()):
		var tutorial_node = tutorial_array[i]

		# If the current loop index matches our tutorial_index (adjusted for 0-index)
		# show it; otherwise, hide it.
		if i == (tutorial_index - 1):
			tutorial_node.show()
		else:
			tutorial_node.hide()

func _ready() -> void:
	# Make sure it starts hidden
	hide()
	update_tutorials()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): # "ui_cancel" is Escape by default
		toggle_pause()

func toggle_pause() -> void:
	# 1. Flip the paused state of the entire engine
	get_tree().paused = !get_tree().paused

	# 2. Show or hide this menu based on that state
	if get_tree().paused:
		show()
		print("Game Paused")
	else:
		hide()
		print("Game Resumed")


func _on_texture_button_2_pressed() -> void:
	toggle_pause()


func _on_prev_pressed() -> void:
	tutorial_index += 1


func _on_next_pressed() -> void:
	tutorial_index -= 1
