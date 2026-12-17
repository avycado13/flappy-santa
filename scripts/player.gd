extends CharacterBody2D

signal died

const SPEED = 300.0 # Santa flight Speed
const GRAVITY = 1500.0
const FLAP_STRENGTH = -400.0

var started = false
var alive = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not alive:
		return
	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		
	if not started:
		return

	velocity.x = SPEED
	velocity.y += GRAVITY * delta

	move_and_slide()

	#tilt santa's sprite up when he jumps and down when he falls
	#(we rotate the sprite and not the whole player, otherwise our collision shape would spin too!)
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)

	if get_slide_collision_count() > 0:
		die()
		# move_and_slide keeps count of everything santa bumped into this frame.
		# if that number isn't zero, he hit something

func die() -> void:
	alive = false
