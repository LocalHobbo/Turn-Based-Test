extends ColorRect

var rand_hp : Array = [10,20,30,35,40]
var rand_dmg : Array = [10,20,30,35,40]

var max_hp : int
var hp  : int
var dmg : int
var crit_dmg := dmg * 2
var crit_chnc := 0.1

func _ready() -> void:
	max_hp = rand_hp.pick_random()
	hp = max_hp
