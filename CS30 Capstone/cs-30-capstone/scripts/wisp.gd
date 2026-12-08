extends CharacterBody2D

var introTimer = 2.0
var hasMoved = false

func _physics_process(delta: float) -> void:

	if get_tree().current_scene.name == "WhisperingWoods":
		introTimer -= delta

		if introTimer <= 0 and not hasMoved:
			hasMoved = true
			var tween = create_tween()
			tween.tween_property(self, "position", Vector2(750, 100), 3.0)
		
		# if player x > 800 move to 1000

	move_and_slide()
