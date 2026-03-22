@abstract
class_name Character
extends Node2D

@export var max_hp := 50
var current_hp : int:
	set(value):
		current_hp = clamp(value, 0, max_hp)
		hp_changed.emit()
		if current_hp == 0:
			character_died.emit()

var shield : int = 0:
	set(value):
		shield = max(value, 0)
		shield_changed.emit()

var status_effects : Dictionary[String, StatusEffect]

@export var sprite : Sprite2D

signal hp_changed
signal shield_changed
signal character_died
signal status_changed

func _ready() -> void:
	current_hp = max_hp

func take_damage(damage : int) -> void:
	if damage <= shield:
		if not self.status_effects.has("Unbreakable"):
			shield -= damage
		damage = 0
	else:
		damage -= shield
		shield = 0

	if damage > 0 and current_hp > 0:
		print("Here")
		play_damage_effect()
		current_hp = clampi(current_hp - damage, 0, max_hp)

func play_damage_effect():
	var tween = create_tween().set_parallel(true)

	var original_pos = sprite.position
	tween.tween_property(sprite, "position", original_pos + Vector2(10, 0), 0.05)
	tween.chain().tween_property(sprite, "position", original_pos, 0.05)


func gain_shield(base_amount: int) -> void:
	var amount = base_amount
	if self.status_effects.has("Dexterity"):
		amount += self.status_effects["Dexterity"].amount
		self.remove_status("Dexterity")

	if self.status_effects.has("Immovable"):
		amount = int(amount * 2)
		self.remove_status("Immovable")

	shield += amount


func reset_shield() -> void:
	if self.status_effects.has("Unbreakable"):
		self.remove_status("Unbreakable")
	else:
		self.shield = 0


func add_status(status: StatusEffect) -> void:
	if status_effects.has(status.name):
		status_effects[status.name].amount += status.amount
	else:
		status_effects[status.name] = status

	status_changed.emit()

func remove_status(status_name: String) -> void:
	if status_effects.has(status_name):
		status_effects.erase(status_name)

	status_changed.emit()


func deal_damage(target: Character, base_damage: int) -> void:
	var initial_hp := target.current_hp
	var damage := base_damage

	if self.status_effects.has("Rage"):
		damage += self.status_effects["Rage"].amount
		self.remove_status("Rage")

	if self.status_effects.has("Berserk"):
		damage = int(damage * 1.5)
		self.remove_status("Berserk")

	target.take_damage(damage)

	if self.status_effects.has("Piercing"):
		target.current_hp -= 1

	if self is Player and self.status_effects.has("Steal") and target.current_hp < initial_hp:
		GameData.money += self.status_effects["Steal"].amount
		self.remove_status("Steal")
