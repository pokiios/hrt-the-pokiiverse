extends Control

func _ready():
	$Label.visible = false

func set_winner(char_name):
	$Label.visible = true
	$Label.text = char_name + " won!!"
