extends Control

var player_name: String = "Unkown"

func _ready() -> void:
	$Label.text = player_name
