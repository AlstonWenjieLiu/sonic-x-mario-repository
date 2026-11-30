extends Node

var score = 0
@onready var user_interface: Label = $"../UserInterface/MarginContainer/HBoxContainer/ScoreLabel"

func add_point():
	score += 1
	user_interface.text = "Score: " + str(score)

func on_sonic_level_completed():
	Global.sonic_lvl += 1

func on_mario_level_completed():
	Global.mario_lvl += 1
