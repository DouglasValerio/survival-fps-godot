extends Node3D
@onready var animation_tree: AnimationTree = %AnimationTree

func damage():
	animation_tree.set("parameters/OneShot/request", true)
