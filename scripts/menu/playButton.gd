extends TextureButton

func buttonDown() -> void:
	SFX.playSound(SFX.press)

func buttonUp() -> void:
	SFX.playSound(SFX.release)
	get_tree().change_scene_to_file("res://scenes/game.tscn")
