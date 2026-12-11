
extends CharacterBody2D

@onready var animatedSprite = $AnimatedSprite2D
@onready var walkParticals = $AnimatedSprite2D/walkParticals
@onready var jumpParticals = $AnimatedSprite2D/jumpParticals

const speed = 200.0
const dashSpeed = 800.0
const dashTime = 0.2
const dashCooldown = 1.0
const jumpVel = -300.0

@onready var walkMat = walkParticals.process_material as ParticleProcessMaterial

var jumpsLeft = 0
var direction = 1
var isDashing = false
var dashTimer = 0.0
var cooldownTimer = 0.0
var wallHopTimer = 0.0
var canMove = true
var intro = false
var introTimer = 4.0
var getUpStarted = false

func _ready() -> void:
	if get_tree().current_scene.name == "WhisperingWoods":
		intro = true
		canMove = false
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("fullscreen"):
		print("Toggle Fullscreen")
		var currentMode = DisplayServer.window_get_mode()
		if currentMode == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _physics_process(delta: float) -> void:

	# INTRODUCTION

	if intro:
		introTimer -= delta

		if introTimer <= 0 and not getUpStarted:
			animatedSprite.play("GetUp")
			getUpStarted = true
			print("PLAYING GETUP")

		if getUpStarted and not animatedSprite.is_playing():
			print("ANIMATION FINISHED")
			animatedSprite.flip_h = true
			intro = false
			canMove = true

		move_and_slide()
		return

	if not canMove:
		move_and_slide()
		return

	# MOVEMENT

	if wallHopTimer > 0:
		wallHopTimer -= delta

	if is_on_floor():
		jumpsLeft = 1

	if not isDashing and not is_on_floor() and not is_on_wall():
		velocity += get_gravity() * delta

	# JUMPING

	if Input.is_action_just_pressed("jump") and not isDashing:
		if is_on_floor():
			# Normal floor jump
			animatedSprite.play("Jump")
			jumpParticals.restart()
			jumpParticals.emitting = true
			velocity.y = jumpVel
			jumpsLeft -= 1

		elif is_on_wall():
			# Wall hop
			animatedSprite.play("Jump")
			jumpParticals.restart()
			jumpParticals.emitting = true
			velocity.y = jumpVel

			var wallNormal = get_wall_normal()
			velocity.x = wallNormal.x * 400.0
			direction = int(wallNormal.x)
			animatedSprite.flip_h = direction == 1

			jumpsLeft -= 1
			wallHopTimer = 0.2

		elif jumpsLeft >= 0:
			# Double jump
			animatedSprite.play("Jump")
			jumpParticals.restart()
			jumpParticals.emitting = true
			velocity.y = jumpVel
			jumpsLeft -= 1

		print(jumpsLeft)

	# DASHING

	if Input.is_action_just_pressed("dash") and not isDashing and cooldownTimer <= 0:
		isDashing = true
		dashTimer = dashTime
		velocity.x = dashSpeed * direction
		velocity.y = 0

	if isDashing:
		animatedSprite.play("Dash")
		dashTimer -= delta
		velocity.x = dashSpeed * direction
		velocity.y = 0

		if dashTimer <= 0:
			isDashing = false
			cooldownTimer = dashCooldown

	else:
		if wallHopTimer > 0:
			pass

		elif is_on_wall() and not is_on_floor() and velocity.y > 0:
			# WALL SLIDE
			var wallNormal = get_wall_normal()
			animatedSprite.flip_h = wallNormal.x > 0
			animatedSprite.offset.x = wallNormal.x * 8
			animatedSprite.play("Wall")

		elif Input.is_action_pressed("left"):
			animatedSprite.flip_h = false
			if is_on_floor():
				walkMat.emission_shape_offset.x = 9
				walkParticals.emitting = true
			animatedSprite.play("Run")
			velocity.x = -speed
			direction = -1

		elif Input.is_action_pressed("right"):
			animatedSprite.flip_h = true
			if is_on_floor():
				walkMat.emission_shape_offset.x = 0
				walkParticals.emitting = true
			walkParticals.emitting = true
			animatedSprite.play("Run")
			velocity.x = speed
			direction = 1

		else:
			animatedSprite.play("Idle")
			if is_on_floor():
				walkParticals.emitting = false
			velocity.x = move_toward(velocity.x, 0, speed)

	# COOLDOWN

	if cooldownTimer > 0:
		cooldownTimer -= delta

	move_and_slide()
