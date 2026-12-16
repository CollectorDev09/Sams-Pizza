extends Button

@onready var pressSFX: AudioStreamPlayer = $"../../KeyPressSFX"
@onready var releaseSFX: AudioStreamPlayer = $"../../KeyReleaseSFX"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")


func buttonDown() -> void:
	pressSFX.play()


func buttonUp() -> void:
	releaseSFX.play()
