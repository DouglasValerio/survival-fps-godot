extends CharacterBody3D

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * 0.5
		%PlayerEyes.rotation_degrees.x -= event.relative.y * 0.2
		%PlayerEyes.rotation_degrees.x = clamp(
			%PlayerEyes.rotation_degrees.x,
			-80.0, 50
		)
