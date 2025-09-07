extends Node3D
var score = 0
@onready var label: Label = %Label

func increase_score():
	score += 1
	label.text = "Score: "+ str(score)


func _on_mob_spawner_mob_spawned(mob: Variant) -> void:
	mob.died.connect(increase_score)


func _on_kill_plane_body_entered(body: Node3D) -> void:
	get_tree().reload_current_scene.call_deferred()
