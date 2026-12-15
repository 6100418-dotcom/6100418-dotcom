extends RichTextLabel

func _ready() -> void:
	# Names of all possible levels
	if get_tree().current_scene.name == "WhisperingWoods":
		text = "Whispering Woods"
	elif get_tree().current_scene.name == "HollowVillage":
		text = "Hollow Village"
	elif get_tree().current_scene.name == "ForgottenDepths":
		text = "Forgotten Depths"
	elif get_tree().current_scene.name == "FrostfallPass":
		text = "Frostfall Pass"
	elif get_tree().current_scene.name == "TheCastle":
		text = "The Castle"
	else:
		text = "error"
	fadeInAndOut()

func fadeInAndOut(duration: float = 2.0) -> void:
	modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 3.0, duration)
	tween.tween_property(self, "modulate:a", 0.0, duration)
