extends Control
@export var bettingResource : BettingButtonResource
var buttonArray : Array[Button]

@onready var text_edit : TextEdit = $VBoxContainer/VBoxContainer/HBoxContainer3/TextEdit
signal bet_placed

var int_max : int = 9223372036854775807
var int_min : int = -9223372036854775808

func _ready():
	for button in $VBoxContainer/VBoxContainer/HBoxContainer.get_children():
		if button is Button:
			buttonArray.push_back(button)
	
	# Find all buttons in HBoxContainer2
	for button in $VBoxContainer/VBoxContainer/HBoxContainer2.get_children():
		if button is Button:
			buttonArray.push_back(button)
		
	# Adds image based on array
	for button in range(buttonArray.size()):
		buttonArray[button].size = Vector2(250, 250)
		buttonArray[button].icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		buttonArray[button].vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP
		buttonArray[button].expand_icon = true
		
		if bettingResource.image_array[button] != null:
			buttonArray[button].icon = bettingResource.image_array[button]
			buttonArray[button].text = bettingResource.name_array[button]
		else:
			print("uhoh! No image for button at index " + str(button))

func _on_button_pressed():
	bettingResource.player_char_bet = bettingResource.name_array[0]


func _on_button_2_pressed():
	bettingResource.player_char_bet = bettingResource.name_array[1]


func _on_button_3_pressed():
	bettingResource.player_char_bet = bettingResource.name_array[2]


func _on_button_4_pressed():
	bettingResource.player_char_bet = bettingResource.name_array[3]


func _on_button_5_pressed():
	bettingResource.player_char_bet = bettingResource.name_array[4]


func _on_button_6_pressed():
	bettingResource.player_char_bet = bettingResource.name_array[5]


func _on_bet_button_pressed():
	var temp_text := text_edit.text
	if int(temp_text) < 0:
		pass
	elif int(temp_text) > int_max:
		temp_text = str(int_max)
	else:
		bettingResource.player_bet_value = int(temp_text)
		if Money.player_money - bettingResource.player_bet_value < int_min:
			Money.player_money = int_min
		else:
			Money.player_money -= bettingResource.player_bet_value
			print("Bet: ", bettingResource.player_char_bet, " ", bettingResource.player_bet_value)
			bet_placed.emit()

	
