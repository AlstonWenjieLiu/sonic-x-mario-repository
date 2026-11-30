extends Node

var score = 0
@onready var user_interface: Label = $"../UserInterface/MarginContainer/HBoxContainer/ScoreLabel"

var sonic_lvl := 1
var mario_lvl := 1

func add_point():
	score += 1
	user_interface.text = "Score: " + str(score)
