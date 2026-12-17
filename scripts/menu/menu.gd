extends Node2D
@onready var bg: Sprite2D = $BG

var dayTexture:Texture2D = preload("uid://dm110dgycwkah")
var nightTexture:Texture2D = preload("uid://qgmcyyy3neo5")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if TimeManager.getCurrentHour() > 17:
		bg.texture = nightTexture
	else:
		bg.texture = dayTexture


## Button stuff
func buttonDown() -> void:
	SFX.playSound(SFX.press)

func buttonUp() -> void:
	SFX.playSound(SFX.release)

func switchMenu(scene:String) -> void:
	get_tree().change_scene_to_file("res://scenes/%s.tscn" % scene)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
