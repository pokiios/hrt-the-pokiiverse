extends Control

@onready var transition_rect : ColorRect = $CanvasLayer/TransitionRect
@onready var transition_rect_player : AnimationPlayer = $CanvasLayer/TransitionRect/AnimationPlayer

@export var LevelArray : Array[PackedScene]

func _ready():
	$CanvasLayer/Label2.text = "$" + str(Money.player_money)
	transition_rect.visible = true
	transition_rect_player.play("FadeIn")
	await transition_rect_player.animation_finished

func _on_level_1_pressed():
	if LevelArray[0] != null:
		_play_fade_out()
		await transition_rect_player.animation_finished
		get_tree().change_scene_to_packed(LevelArray[0])

func _on_level_2_pressed():
	if LevelArray[1] != null:
		_play_fade_out()
		await transition_rect_player.animation_finished
		get_tree().change_scene_to_packed(LevelArray[1])

func _on_level_3_pressed():
	if LevelArray[2] != null:
		_play_fade_out()
		await transition_rect_player.animation_finished
		get_tree().change_scene_to_packed(LevelArray[2])

func _on_level_4_pressed():
	if LevelArray[3] != null:
		_play_fade_out()
		await transition_rect_player.animation_finished
		get_tree().change_scene_to_packed(LevelArray[3])

func _on_level_5_pressed():
	if LevelArray[4] != null:
		_play_fade_out()
		await transition_rect_player.animation_finished
		get_tree().change_scene_to_packed(LevelArray[4])

func _on_level_6_pressed():
	if LevelArray[5] != null:
		_play_fade_out()
		await transition_rect_player.animation_finished
		get_tree().change_scene_to_packed(LevelArray[5])

func _play_fade_out():
	transition_rect.visible = true
	transition_rect_player.play("FadeOut")
