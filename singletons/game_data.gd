extends Node

var money := 0 :
	set(value):
		money = value
		money_changed.emit()

signal money_changed

@export var dice_inventory := DiceInventory.new().initialize()

enum ActionType { ATTACK, STEAL, SHIELD, REROLL }
var action_levels := {
	ActionType.ATTACK : 1,
	ActionType.STEAL  : 1,
	ActionType.SHIELD : 1,
	ActionType.REROLL : 1
}

signal action_upgraded

func upgrade_action(action: ActionType) -> void:
	action_levels[action] += 1
	action_upgraded.emit()

const ATTACK_1 = preload("uid://3iyine876n7w")
const ATTACK_2 = preload("uid://d3ed186qyfmwl")
const ATTACK_3 = preload("uid://bj6j38rtihfc5")
const ATTACK_4 = preload("uid://7qo6wi2vtr8f")
const ATTACK_5 = preload("uid://y074h24x2d0b")
const ATTACK_6 = preload("uid://bmbg7c2vnmupn")

const SHIELD_1 = preload("uid://c44ok48q552nm")
const SHIELD_2 = preload("uid://bmun6dlkitsab")
const SHIELD_3 = preload("uid://b6dutkynenmb4")
const SHIELD_4 = preload("uid://b116odhswbi2p")
const SHIELD_5 = preload("uid://da1bd08pc8ip4")
const SHIELD_6 = preload("uid://kyql6tw7xvi8")

const STEAL_1 = preload("uid://cnkg0s8j88rba")
const STEAL_2 = preload("uid://b0ntymeq56p2e")
const STEAL_3 = preload("uid://b1bkkc8sau65i")
const STEAL_4 = preload("uid://bdykowht78sy6")
const STEAL_5 = preload("uid://vi86gbmsbaes")
const STEAL_6 = preload("uid://my01lcee6tg8")

const REROLL_1 = preload("uid://c7goa06ovvtc8")
const REROLL_2 = preload("uid://besmnqueqhsxi")
const REROLL_3 = preload("uid://bm0xngpb3i37u")
const REROLL_4 = preload("uid://c0xqa4komxjsp")
const REROLL_5 = preload("uid://2u37m8llido1")
const REROLL_6 = preload("uid://cob1mnjksj0gt")

var action_data: Dictionary = {
	ActionType.ATTACK: [
		ATTACK_1,
		ATTACK_2,
		ATTACK_3,
		ATTACK_4,
		ATTACK_5,
		ATTACK_6
	],
	ActionType.STEAL: [
		STEAL_1,
		STEAL_2,
		STEAL_3,
		STEAL_4,
		STEAL_5,
		STEAL_6
	],
	ActionType.SHIELD: [
		SHIELD_1,
		SHIELD_2,
		SHIELD_3,
		SHIELD_4,
		SHIELD_5,
		SHIELD_6
	],
	ActionType.REROLL: [
		REROLL_1,
		REROLL_2,
		REROLL_3,
		REROLL_4,
		REROLL_5,
		REROLL_6
	]
}


var game_level := 1
var player_hp : int
