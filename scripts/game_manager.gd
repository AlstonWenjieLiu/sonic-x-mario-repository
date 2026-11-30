extends Node

var score = 0
@onready var user_interface: Label = $"../UserInterface/MarginContainer/HBoxContainer/ScoreLabel"

func add_point():
	score += 1
	user_interface.text = "Score: " + str(score)
	if score >= 50:
		on_sonic_level_completed()

func on_sonic_level_completed() -> void:
	LvlSwitcher.sonic_lvl += 1

func on_mario_level_completed() -> void:
	LvlSwitcher.mario_lvl += 1
