extends Node

const MOD_DIR := "bernier154-bin_node"
const LOG_NAME := "bernier154-bin_node:Main"


var mod_dir_path := ""

func _init() -> void:
	mod_dir_path = ModLoaderMod.get_unpacked_dir().path_join(MOD_DIR)


func _ready() -> void:
	get_node("/root/Data").windows['window_bin'] = {
		"name": "Trash bin",
		"icon": "trash_bin",
		"description": "Empty resources in the void.",
		"scene": "window_bin",
		"group": "",
		"category": "utility",
		"level": 0,
		"requirement": "",
		"hidden": false,
		"attributes":{
			"limit": -1
		},
		"data": {},
		"guide": "Empty resources."
	}
