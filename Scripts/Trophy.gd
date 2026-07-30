extends Area2D

signal has_been_taken

func _on_body_entered(body):
	$AudioStreamPlayer2D.play()
	MusicPlayer.stop()
	has_been_taken.emit(body)
	get_tree().paused = true
	$Timer.start()	
