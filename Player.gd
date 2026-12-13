extends Area2D
signal gameover

onready var anim_sprite = $AnimatedSprite

const jvelocity = -200.0
const g = 500.0
var velocity = Vector2.ZERO
var bird
#const rot_speed = 300
var rot_speed = 0


func _ready():
	rand_bird()
	anim_sprite.animation = bird + "_flap"

func rand_bird() -> void:
	randomize()
	bird = randi() % 2
	if bird == 1:
		bird = "yellow"
	else:
		bird = "red"

func _process(delta):
	velocity.y += g * delta
	"""
	if rotation_degrees <= 45.0 and velocity.y > 0:
		rotation_degrees += rot_speed * delta
	else: if rotation_degrees > -45.0:
		rotation_degrees -= rot_speed * delta
	"""
	#rotation_degrees = lerp(rotation_degrees, 90.0, rot_speed * delta)
	rot_speed += 5 * delta
	rotation_degrees = clamp(rotation_degrees + rot_speed, -360, 30)
	
	if Input.is_action_just_pressed("flap"):
		rotation_degrees = -30
		rot_speed = 0.0
		velocity.y = jvelocity
		anim_sprite.stop()
		anim_sprite.frame = 0
		anim_sprite.play()
	position += velocity * delta

func _on_Player_body_entered(body):
	anim_sprite.stop()
	emit_signal("gameover")
	
