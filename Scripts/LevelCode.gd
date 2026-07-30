extends Node2D

@export var level_music : int

@onready var trophy : Area2D = $Trophy
@onready var trophy_timer : Timer = $Trophy/Timer
@onready var transition_rect : ColorRect = $Timer/TransitionRect
@onready var transition_rect_player : AnimationPlayer = $Timer/TransitionRect/AnimationPlayer
@onready var betting_scene = $Timer/BettingScene

var level_selector : PackedScene
var int_max : int = 9223372036854775807
var int_min : int = -9223372036854775808

func _ready():
	$Timer/Label2.text = "$" + str(Money.player_money)
	betting_scene.visible = false
	level_selector = load("res://Scenes/Menus/level_select.tscn")
	trophy.has_been_taken.connect(on_trophy_taken)
	trophy_timer.timeout.connect(_on_timer_timeout)
	betting_scene.bet_placed.connect(_on_bet_placed)
	transition_in()

#func _generate_map_collision():
	#var data = map.texture.get_image()
	#
	#var bitmap = BitMap.new()
	#bitmap.create_from_image_alpha(data, 0.1)
	#
	#var polys = bitmap.opaque_to_polygons(
		#Rect2(
			#Vector2.ZERO,
			 #map.texture.get_size()
		#)
		#,1
	#)
	#
	#for poly in polys:
		#var collision_polygon = CollisionPolygon2D.new()
		#collision_polygon.polygon = poly
		#$Node2D.add_child(collision_polygon)
	#
		#if map.centered:
			#collision_polygon.position -= Vector2(bitmap.get_size()/2)

func on_trophy_taken(body):
	if body is Creature:
		var winner_name = body.charName
		$Timer/WinnerTextUi.set_winner(winner_name)
		$Timer/WinnerTextUi.visible = true
		if winner_name == betting_scene.bettingResource.player_char_bet:
			if (Money.player_money + betting_scene.bettingResource.player_bet_value) < int_max:
				Money.player_money += betting_scene.bettingResource.player_bet_value * 2
			else:
				Money.player_money += int_min
			$Timer/Label2.text = str(Money.player_money)

func transition_in():
	transition_rect.visible = true
	get_tree().paused = true
	transition_rect_player.play("FadeIn")
	await transition_rect_player.animation_finished
	betting_scene.visible = true

func _on_timer_timeout():
	$Timer/WinnerTextUi.visible = false
	transition_rect.visible = true
	transition_rect_player.play("FadeOut")
	await transition_rect_player.animation_finished
	get_tree().change_scene_to_file("res://Scenes/Menus/level_select.tscn")
	#get_tree().quit(0)

func _on_bet_placed():
	betting_scene.visible = false
	$Timer/Label2.text = "$" + str(Money.player_money)
	start_race()

func start_race():
	get_tree().paused = false
	MusicPlayer._play_music(level_music)
