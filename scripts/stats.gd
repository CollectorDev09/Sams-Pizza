extends CanvasLayer

@onready var bigText: Label = $BigText
@onready var accuracyText: Label = $AccuracyText
@onready var scoreText: Label = $ScoreText

@onready var accuracy:float;

func getAccuracy(correct:float,total:float) -> float:
	accuracy = 100 * (correct/total)
	
	return accuracy

func complete(points: int, totalOrders: int, accuracy: float):
	show()
	SaveLoad.SaveFileData.points = points
	SaveLoad.SaveFileData.accArray.append(accuracy)
	SaveLoad.resetAccuracy()
	SaveLoad.SaveFileData.totalOrders += totalOrders
	SaveLoad._save()
	
	if accuracy <= 25:
		bigText.text = "You suck!"
		bigText.add_theme_color_override("font_color", Color.RED)
	elif accuracy <= 70:
		bigText.text = "Could be better..."
		bigText.add_theme_color_override("font_color", Color.CHOCOLATE)
	elif accuracy <= 95:
		bigText.text = "Good Job!"
		bigText.add_theme_color_override("font_color", Color.GREEN_YELLOW)
	else:
		bigText.text = "Amazing!!!"
		bigText.add_theme_color_override("font_color", Color.PALE_GOLDENROD)
	
	scoreText.text = "Points: %d" % points
	accuracyText.text = "Accuracy: %.2f%%" % accuracy
