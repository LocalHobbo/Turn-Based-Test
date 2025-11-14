extends Node2D

@onready var enemy_health_bar: ProgressBar = $Enemy/EnemyInfo/EnemyHealthBar
@onready var rest_timer: Timer = $RestTimer

@onready var player: ColorRect = $Player
@onready var enemy: ColorRect = $Enemy
@onready var output_label: RichTextLabel = $OutputContainer/OutputLabel
@onready var output_container: ColorRect = $OutputContainer
@onready var action_container: ColorRect = $ActionContainer
@onready var win_label: Label = $WinLabel
@onready var enemy_hp_label: Label = $Enemy/EnemyInfo/EnemyHpLabel
@onready var reload_timer: Timer = $ReloadTimer

var dmg_type : String
var damage : int

func _ready() -> void:
	enemy_hp_label.text = str(str(enemy.hp) + "/" + str(enemy.max_hp))
	dmg_type = ""
	enemy_health_bar.max_value = enemy.max_hp
	enemy_health_bar.value = enemy.hp
	output_container.visible = false
	win_label.visible = false

func update():
	enemy_hp_label.text = str(str(enemy.hp) + "/" + str(enemy.max_hp))

	if enemy.hp <= 0:
		enemy.queue_free()
		action_container.visible = false
		win_label.visible = true
		reload_timer.start()
		return
	else :
		enemy_health_bar.value = enemy.hp

func _on_attack_button_pressed() -> void:
	rest_timer.start()
	player.attack()
	action_container.visible = false
	output_container.visible = true

func _on_dmg_type_declared() -> void:
	pass


func _on_player_dmg_type_declared() -> void:
	dmg_type = "CRITICAL "
	damage = player.crit_dmg
	output_label.text += "You dealt " + dmg_type + str(damage) + " damage!\n"

func _on_player_reset_dmg_type() -> void:
	dmg_type = ""
	damage = player.dmg
	output_label.text += "You dealt " + str(damage) + " damage!\n"


func _on_rest_timer_timeout() -> void:
	output_container.visible = false
	action_container.visible = true
	if enemy == null:
		action_container.visible = false
		


func _on_reload_timer_timeout() -> void:
	get_tree().reload_current_scene()
