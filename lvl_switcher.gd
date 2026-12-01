extends Node

var sonic_lvl: int = 1
var mario_lvl: int = 1

func switch_level():
	get_tree().change_scene_to_file("res://scenes/maps/levels/lvl" + str(LvlSwitcher.sonic_lvl) + ".tscn")
