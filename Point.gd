
extends Node2D

@onready var Fire = $Burn/Area2D/Fire
var maxFireHeight = 790 
var FireRisespeed = 40
var Relaxtime := 0.5

var Points := 0
@onready var Pointcountlabel = $Points

var DebounceBetweenTileChoice := 1.0
var Debouncetime := 5.0

var hasanswered = true
var ChosenTile := 0

@onready var Button1 = $ClickPanel/BottomLeft
@onready var Button2 = $ClickPanel/BottomMiddle
@onready var Button3 = $ClickPanel/BottomRight
@onready var Button4 = $ClickPanel/CentreLeft
@onready var Button5 = $ClickPanel/CentreMiddle
@onready var Button6 = $ClickPanel/CentreRight
@onready var Button7 = $ClickPanel/UpperLeft
@onready var Button8 = $ClickPanel/UpperMiddle
@onready var Button9 = $ClickPanel/UpperRight

@onready var ArrowRight = $ClickPanel/RightArrow
@onready var DownArrow = $ClickPanel/DownArrow

var JumpMeter := 0.0 #100 is max
var JumpChargespeed := 10.0
@onready var ActualJumpmeter = $Actualmeter
var JumpStutter := 2.0
var JumpStutterLength := 0.25
var Minimummousetime := 0.5
var Mousetime := 0.0
var Slowdownafterpzl := 0.0 #If it is above zero it will slow down jump meter increase by Slwdwn
var Slwdwn := 0.8
var Alive = true
@onready var Deathsound = $"Sound Effects/Synth"
@onready var Correctsound = $"Sound Effects/PickupCoin(1)"
var Deathsoundalready := false
var imminentwin := 1.0

@onready var Clickpanel := $ClickPanel

func storeslowdown():
	Pointcountlabel.modulate = Color(1.0, 0.0, 0.0, 1.0)
	var PointTween = Pointcountlabel.create_tween()
	PointTween.tween_property(Pointcountlabel, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)

func TileChosen():
	var Choice = randi_range(1, 9)
	if ChosenTile != 0 and hasanswered == true:
		DebounceBetweenTileChoice = Debouncetime
		ChosenTile = 0
	elif ChosenTile != 0 and hasanswered == false:
		Die()
	elif ChosenTile == 0:
		ChosenTile = Choice
		DebounceBetweenTileChoice = Debouncetime + 1
		Debouncetime = clampf(Debouncetime - 0.1, 1.0, 5.0)
		hasanswered = false
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		if Choice == 1:
			DownTween.tween_property(DownArrow, "position", Vector2(0, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, 0), 1)
		elif Choice == 2:
			DownTween.tween_property(DownArrow, "position", Vector2(130, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, 0), 1)
		elif Choice == 3:
			DownTween.tween_property(DownArrow, "position", Vector2(260, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, 0), 1)
		elif Choice == 4:
			DownTween.tween_property(DownArrow, "position", Vector2(0, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, -130), 1)
		elif Choice == 5:
			DownTween.tween_property(DownArrow, "position", Vector2(130, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, -130), 1)
		elif Choice == 6:
			DownTween.tween_property(DownArrow, "position", Vector2(260, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, -130), 1)
		elif Choice == 7:
			DownTween.tween_property(DownArrow, "position", Vector2(0, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, -260), 1)
		elif Choice == 8:
			DownTween.tween_property(DownArrow, "position", Vector2(130, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, -260), 1)
		elif Choice == 9:
			DownTween.tween_property(DownArrow, "position", Vector2(260, -260), 1)
			RightTween.tween_property(ArrowRight, "position", Vector2(390, -260), 1)

func PointGain():
	FireRisespeed = clamp(FireRisespeed + 10, 40, 180)
	Relaxtime = 0.5
	Points += 1
	Pointcountlabel.text = str(Points)
	JumpChargespeed = clampf(JumpChargespeed + 2.5, 10, 40)
	var Spiketween = Fire.create_tween()
	Spiketween.tween_property(Fire, "position", Vector2(Fire.position.x, clamp(Fire.global_position.y + 150, maxFireHeight, 1000)), 0.5)
	if JumpStutter < 0.35:
		JumpStutter = 0.35
	if Points == 10:
		var whitescreen = $Sprite2D.create_tween()
		whitescreen.tween_property($Sprite2D, "modulate", Color(), 1)

func Die():
	if Alive == true:
		Alive = false
		$CharacterBody2D.Alive = false
		$Walls/Floor/CollisionShape2D.queue_free()
		var Camtween = $Camera2D.create_tween()
		Camtween.tween_property($Camera2D, "offset", Vector2(1000, 2000), 2.5)
		$CharacterBody2D.velocity.y = -500

func Jump():
	JumpMeter -= 40
	if JumpStutter < JumpStutterLength:
		JumpStutter = JumpStutterLength

func _process(delta: float) -> void:
	if Points == 10:
		imminentwin -= delta
		if imminentwin <= 0:
			get_tree().change_scene_to_file("res://credits.tscn")
	if Alive == true:
		Slowdownafterpzl -= delta
		var mousepos = get_global_mouse_position()
		if Slowdownafterpzl > 0:
			Slwdwn = 0.8
		else:
			Slwdwn = 1.0
		
		if mousepos.x < 270 and mousepos.x > 120 and mousepos.y < -145 and mousepos.y > -460:
			Mousetime += delta
			JumpStutter -= delta
			if JumpStutter <= 0:
				JumpMeter += delta * JumpChargespeed * 0.5 * Slwdwn
			JumpMeter = clampf(JumpMeter, 0, 100)
		else:
			Mousetime -= delta
			JumpStutter -= delta
			if JumpStutter <= 0:
				JumpMeter += delta * JumpChargespeed * Slwdwn
			JumpMeter = clampf(JumpMeter, 0, 100)
		
		Mousetime = clampf(Mousetime, 0, 1)
		
		if Mousetime >= Minimummousetime:
			for i in range(0, 11):
				var Chosenbutton = Clickpanel.get_child(i)
				var Tweenchosen = Chosenbutton.create_tween()
				Tweenchosen.tween_property(Chosenbutton, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.2)
		else:
			for i in range(0, 11):
				var Chosenbutton = Clickpanel.get_child(i)
				var Tweenchosen = Chosenbutton.create_tween()
				Tweenchosen.tween_property(Chosenbutton, "modulate", Color(1.0, 1.0, 1.0, 1.0), 1.0)
		
		ActualJumpmeter.size.y = JumpMeter * 3.2
		
		if JumpMeter == 100:
			Die()
		
		if Relaxtime <= 0:
			Fire.global_position.y = clamp(Fire.global_position.y - FireRisespeed * delta, maxFireHeight, 1000)
		else: 
			Relaxtime -= delta
		
		if DebounceBetweenTileChoice <= 0:
			TileChosen()
		else:
			DebounceBetweenTileChoice -= delta
	else:
		if $CharacterBody2D.global_position.y >= 2700 and Deathsoundalready == false:
			Deathsoundalready = true
			Deathsound.play()
			$CPUParticles2D.global_position.x = $CharacterBody2D.global_position.x
			$CPUParticles2D.emitting = true

func Characterenter(_Body) -> void:
	print("89")
	Die()

func _on_bottom_left_pressed() -> void:
	if ChosenTile == 1:
		hasanswered = true
		Button1.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button1, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button1.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button1.create_tween()
			ButTween.tween_property(Button1, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_bottom_middle_pressed() -> void:
	if ChosenTile == 2:
		hasanswered = true
		Button2.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button2, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button2.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button2.create_tween()
			ButTween.tween_property(Button2, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_bottom_right_pressed() -> void:
	if ChosenTile == 3:
		hasanswered = true
		Button3.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button3, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button3.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button3.create_tween()
			ButTween.tween_property(Button3, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_centre_left_pressed() -> void:
	if ChosenTile == 4:
		hasanswered = true
		Button4.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button4, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button4.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button4.create_tween()
			ButTween.tween_property(Button4, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_centre_middle_pressed() -> void:
	if ChosenTile == 5:
		hasanswered = true
		Button5.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button5, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button5.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button5.create_tween()
			ButTween.tween_property(Button5, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_centre_right_pressed() -> void:
	if ChosenTile == 6:
		hasanswered = true
		Button6.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button6, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button6.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button6.create_tween()
			ButTween.tween_property(Button6, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_upper_left_pressed() -> void:
	if ChosenTile == 7:
		hasanswered = true
		Button7.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button7, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button7.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button7.create_tween()
			ButTween.tween_property(Button7, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_upper_middle_pressed() -> void:
	if ChosenTile == 8:
		hasanswered = true
		Button8.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button8, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button8.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button8.create_tween()
			ButTween.tween_property(Button8, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()

func _on_upper_right_pressed() -> void:
	if ChosenTile == 9:
		hasanswered = true
		Button9.self_modulate = Color(0.0, 1.0, 0.0, 1.0)
		var ButTween = Button1.create_tween()
		ButTween.tween_property(Button9, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
		var DownTween = DownArrow.create_tween()
		var RightTween = ArrowRight.create_tween()
		DownTween.tween_property(DownArrow, "position", Vector2(600, -260), 1)
		RightTween.tween_property(ArrowRight, "position", Vector2(390, -530), 1)
		Slowdownafterpzl = 0.4
		Correctsound.play()
	else:
		if hasanswered == false:
			Button9.self_modulate = Color(1.0, 0.0, 0.0, 1.0)
			var ButTween = Button9.create_tween()
			ButTween.tween_property(Button9, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.5)
			Die()
