extends Control

@onready var transition_rect : ColorRect = $CanvasLayer/TransitionRect
@onready var transition_rect_player : AnimationPlayer  = $CanvasLayer/TransitionRect/AnimationPlayer
@export var next_scene : PackedScene

func _ready():
	transition_rect.visible = false
		
func _on_play_button_pressed():
	transition_rect.visible = true
	transition_rect_player.play("FadeOut")
	await transition_rect_player.animation_finished
	get_tree().change_scene_to_packed(next_scene)


func _on_quit_button_pressed():
	transition_rect.visible = true
	transition_rect_player.play("FadeOut")
	await transition_rect_player.animation_finished
	get_tree().quit(0)
	
