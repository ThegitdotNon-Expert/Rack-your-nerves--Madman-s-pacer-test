extends Button

var timeleft = 0.8
var timemove := false

func _on_pressed() -> void:
	timemove = true
	var tweenbutton = $".".create_tween()
	tweenbutton.tween_property($".", "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.6)

func _process(delta: float) -> void:
	if timemove == true:
		timeleft -= delta
	
	if timeleft <= 0:
		get_tree().change_scene_to_file("res://slideshow.tscn")
