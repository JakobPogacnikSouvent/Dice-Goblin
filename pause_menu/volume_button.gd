extends Control

const _1 = preload("uid://wikmh5387qj8")
const _2 = preload("uid://cxtnfb35c7h4h")
const _3 = preload("uid://bbunp3dgkroel")
const _4 = preload("uid://cvqcjkneqlpui")
const _5 = preload("uid://bvjb46ljbjt0l")
const _6 = preload("uid://2fr4xrys4rxp")
const _7 = preload("uid://bhdab086puxxa")
const _8 = preload("uid://b4kl6ewyr5spw")
const _9 = preload("uid://b28kmdn7gw5y3")
const _10 = preload("uid://dijmdft5oauu8")
const _11 = preload("uid://dnoaslr6sd2jb")
const _12 = preload("uid://ck8pjus04cpir")
const _13 = preload("uid://g05d2ocv4iw3")
const _14 = preload("uid://g0tbi73aoxfs")
const _15 = preload("uid://cxff8bjhfs8vs")
const _16 = preload("uid://ctdryvvh50k0q")
const _17 = preload("uid://bqh7irnhb4fms")
const _18 = preload("uid://c3xs4ek5q2uex")
const _19 = preload("uid://c0k21sl55w8px")
const _20 = preload("uid://uhtx3gr0wgys")
const X = preload("uid://bsniuckgs6cek")

@export var bus_name : String = "Master"

var volume := 10:
	set(value):
		volume = clampi(value, 0, 20)
		update_number()
		update_bus_volume()

var number_arr := [
	X,
	_1,
	_2,
	_3,
	_4,
	_5,
	_6,
	_7,
	_8,
	_9,
	_10,
	_11,
	_12,
	_13,
	_14,
	_15,
	_16,
	_17,
	_18,
	_19,
	_20
]

func _ready() -> void:
	# Initialize the bus to match the starting variable
	update_bus_volume()

func update_bus_volume() -> void:
	var bus_index = AudioServer.get_bus_index(bus_name)

	if bus_index == -1:
		push_error("Audio bus '" + bus_name + "' not found!")
		return

	# 1. Convert 0-20 range to a 0.0-1.0 float (percentage)
	var volume_percent = float(volume) / 20.0

	# 2. Convert that percentage to Decibels
	# linear_to_db(0.5) is roughly -6dB, which sounds like "half volume"
	var db_value = linear_to_db(volume_percent)

	# 3. Apply to the bus
	AudioServer.set_bus_volume_db(bus_index, db_value)

	# 4. Mute the bus entirely if volume is 0 to save CPU/prevent buzzing
	AudioServer.set_bus_mute(bus_index, volume == 0)

func update_number() -> void:
	$Number.texture = number_arr[volume]

func _on_plus_pressed() -> void:
	volume += 1

func _on_minus_pressed() -> void:
	volume -= 1
