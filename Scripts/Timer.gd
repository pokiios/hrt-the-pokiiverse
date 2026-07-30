extends CanvasLayer

var time : float = 0.0
var stopped : bool = false

func _process(delta):
	if stopped:
		return
	time += delta
	update_stopwatch_label()

func update_stopwatch_label():
	$CanvasLayer/Label.text = str(time_to_string())

func time_to_string():
	var msec = fmod(time, 1) * 1000
	var sec = fmod(time, 60)
	var min = time / 60
	var format_string = "%02d:%02d:%02d"
	var actual_string = format_string % [min, sec, msec]
	return actual_string

func _reset():
	time = 0.0
