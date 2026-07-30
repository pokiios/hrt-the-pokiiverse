extends AudioStreamPlayer2D

@export var music_playlist : Array[AudioStream]

var curr_song : AudioStream

func _ready():
	pass

func _play_music(audio_num : int):
	stream = music_playlist[audio_num]
	play()	
