class_name Menu2D extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# The Utilities that this Menu2D class brings
func buttonDown() -> void:
	SFX.playSound(SFX.press)

func buttonUp() -> void:
	SFX.playSound(SFX.release)

func switchMenu(scene:String) -> void:
	get_tree().change_scene_to_file("res://scenes/%s.tscn" % scene)
