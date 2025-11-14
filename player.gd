extends ColorRect

signal DMG_TYPE_DECLARED
signal RESET_DMG_TYPE

@onready var enemy: ColorRect = $"../Enemy"

var hp := 10
var dmg := 2
var crit_dmg := dmg * 2
var crit_chnc := 0.5

func attack():
	var crit_check 
	crit_check = randf()
	if crit_check >= crit_chnc:
		enemy.hp -= dmg
		RESET_DMG_TYPE.emit()
	elif crit_check <= crit_chnc:
		enemy.hp -= crit_dmg
		DMG_TYPE_DECLARED.emit()
	$"..".update()
