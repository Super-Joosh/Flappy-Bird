extends Area2D
signal gameover

onready var anim_sprite = $AnimatedSprite
onready var anim_player = $AnimationPlayer

const jvelocity = -200.0
const g = 500.0
var velocity = Vector2.ZERO
var bird
#const rot_speed = 300
var rot_speed = 0
var anim


func _ready():
	rand_bird()
	anim_player.play("get_ready")
	player_move(false)
	anim = bird + "_flap"
	anim_sprite.animation = anim
	anim_sprite.frames.set_animation_loop(anim, true)
	anim_sprite.play()
	print("Anim: ", anim_sprite.animation, " | Frames: ", anim_sprite.frames.get_frame_count(anim), " | FPS: ", anim_sprite.frames.get_animation_speed(anim))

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
	rot_speed += 8 * delta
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
	print("gameover")
	emit_signal("gameover")
	
func player_move(value: bool) -> void:
	set_process(value)
	
func stop_moving():
	set_process(false)
	anim_sprite.stop()
	anim_player.stop()
	
func start():
	anim_player.seek(0.0, true)
	anim_player.stop()
	set_process(true)
	rotation_degrees = -30
	rot_speed = 0.0
	velocity.y = jvelocity
	anim_sprite.stop()
	anim_sprite.frame = 0
	anim_sprite.play()
