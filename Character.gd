extends CharacterBody2D

var Jump := 900.0
var Gravitypersecond := 1300
var Raycastlength := 35
var Movedir := 1
var Speed := 35000
var slammed := 0.0
@onready var Raycast := $Raycast
@onready var Point = $".."
var slamming := false
var jumpbuffer := 0.0
var points := 0
var storeslowdown := false
@export var Alive := true
var leftforslowdown := 10
@onready var Sprited = $AnimatedSprite2D
@onready var SoundJump = $Jump
var hasdied := false

func _physics_process(delta: float) -> void:
	if Alive == true:
		if is_on_floor():
			slamming = false
			velocity.y = 0
			Sprited.animation = "Walk"
		
		if ( Input.is_action_just_pressed("Jump") and is_on_floor() ) or (jumpbuffer > 0 and is_on_floor()):
			velocity.y -= Jump
			Point.Jump()
			SoundJump.pitch_scale = randf_range(0.9, 1.1)
			SoundJump.play()
		
		if not is_on_floor():
			Sprited.animation = "Air"
			velocity.y += Gravitypersecond * delta
		
		if Input.is_action_just_pressed("Jump") and not is_on_floor():
			jumpbuffer = 0.2
		
		velocity.x = Movedir * Speed * delta
		
		if Raycast.is_colliding():
			if Sprited.flip_h == false:
				Sprited.flip_h = true
			else:
				Sprited.flip_h = false
			Movedir *= -1
			Raycast.target_position.x = Raycastlength * Movedir
			if velocity.y < 0:
				velocity.y = 0
			Point.PointGain()
			points += 1
			
			if storeslowdown == true:
				storeslowdown = false
				Speed = 10000
				var tweenspeed = create_tween()
				tweenspeed.tween_property(self, "Speed", 35000, 1)
				Jump = 200
				var tweenjump = create_tween()
				tweenjump.tween_property(self, "Jump", 900, 1)
				leftforslowdown = 9
			
			leftforslowdown -= 1
			
			if points > 40:
				if leftforslowdown <= 6:
					storeslowdown = true
					Point.storeslowdown()
			elif points > 30:
				if leftforslowdown <= 4:
					storeslowdown = true
					Point.storeslowdown()
			elif points > 20:
				if leftforslowdown <= 2:
					storeslowdown = true
					Point.storeslowdown()
			elif points > 10:
				if leftforslowdown <= 0:
					storeslowdown = true
					Point.storeslowdown()
		
		jumpbuffer -= delta
		
		move_and_slide()
	else:
		if hasdied == false:
			hasdied = true
			Sprited.modulate = Color(1.0, 0.0, 0.0, 1.0)
			var Spritetween = Sprited.create_tween()
			Spritetween.tween_property(Sprited, "modulate", Color(1.0, 1.0, 1.0, 1.0), 1.2)
			SoundJump.pitch_scale = 1.3
			SoundJump.play()
		velocity.x = move_toward(velocity.x, 0, delta * 300)
		velocity.y += Gravitypersecond * delta
		move_and_slide()
