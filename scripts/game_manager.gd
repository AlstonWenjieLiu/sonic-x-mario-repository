extends Node

var score = 0
@onready var user_interface: Label = $"../UserInterface/MarginContainer/HBoxContainer/ScoreLabel"

func add_point():
	score += 1
	user_interface.text = "Score: " + str(score)
	if score >= 3: #testing sets it to 3, normally it should be 50
		on_sonic_level_completed()
		print("current lvl " + str(LvlSwitcher.sonic_lvl))
		score = 0

func on_sonic_level_completed() -> void:
	LvlSwitcher.sonic_lvl += 1
	LvlSwitcher.switch_level()

func on_mario_level_completed() -> void:
	LvlSwitcher.mario_lvl += 1
