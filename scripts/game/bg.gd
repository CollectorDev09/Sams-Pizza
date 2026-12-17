extends CanvasLayer
@onready var bg:Sprite2D = $BG

var dayTexture:Texture2D = preload("uid://bkvf58qiuok3")
var nightTexture:Texture2D = preload("uid://bqjjjoblcrm2i")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if TimeManager.getCurrentHour() > 17:
		bg.texture = nightTexture
	else:
		bg.texture = dayTexture
