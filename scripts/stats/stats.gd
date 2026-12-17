extends Node2D
@onready var scoreLabel: Label = $ScoreLabel
@onready var accuracyLabel: Label = $AccuracyLabel
@onready var orderslabel: Label = $OrdersLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SaveLoad._load()
	scoreLabel.text = "Points: %d" % SaveLoad.SaveFileData.points
	accuracyLabel.text = "Accuracy: %.2f%%" % SaveLoad.SaveFileData.accuracy
	orderslabel.text = "Total Orders: %d" % SaveLoad.SaveFileData.totalOrders


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


## Button stuff
func buttonDown() -> void:
	SFX.playSound(SFX.press)

func buttonUp() -> void:
	SFX.playSound(SFX.release)

func switchMenu(scene:String) -> void:
	get_tree().change_scene_to_file("res://scenes/%s.tscn" % scene)
