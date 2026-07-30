extends ColorRect

@onready var anim_player = $AnimationPlayer
signal has_finished

func _ready():
	visible = false

func _fade_in():
	anim_player.play("FadeIn")

func _fade_out():
	anim_player.play("FadeOut")
