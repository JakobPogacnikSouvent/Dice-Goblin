class_name EnemyLoader
extends Node2D

@export var combat_manager : CombatManager

const SLIME = preload("uid://bm0bc4ligta2v")
const SOLDIER = preload("uid://croa4vgu1anv0")
const FLYING = preload("uid://nq428brkmnmc")
const BOSS = preload("uid://qr26uh7kseq")

func _ready() -> void:
	var enemy_tsc : PackedScene
	match GameData.game_level:
		1:
			enemy_tsc = SOLDIER
		2:
			enemy_tsc = SLIME
		3:
			enemy_tsc = FLYING
		_:
			enemy_tsc = BOSS
	var enemy_instance = enemy_tsc.instantiate() as Enemy
	add_child(enemy_instance)
	combat_manager.enemy = enemy_instance
