extends TextureButton
@onready var pressSFX: AudioStreamPlayer = $"../KeyPressSFX"
@onready var releaseSFX: AudioStreamPlayer = $"../KeyReleaseSFX"

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func buttonDown() -> void:
	pressSFX.play()
	

func buttonUp() -> void:
	releaseSFX.play()
