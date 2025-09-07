extends Node3D

signal mob_spawned(mob)

@export var mob_to_spawn: PackedScene = null
@onready var marker_3d: Marker3D = %Marker3D
@onready var spawn_timer: Timer = %SpawnTimer


func _on_spawn_timer_timeout() -> void:
	var new_mob = mob_to_spawn.instantiate()
	add_child(new_mob)
	new_mob.global_position = marker_3d.global_position
	mob_spawned.emit(new_mob)
	
	
