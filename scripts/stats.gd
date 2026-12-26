class_name GameStats
extends CanvasLayer

@onready var accuracy:float;

func getAccuracy(correct:float,total:float) -> float:
	accuracy = 100 * (correct/total)
	
	return accuracy

func complete(points: int, totalOrders: int, _accuracy: float):
	show()
	
	var bigText: Label = $BigText
	var accuracyText: Label = $AccuracyText
	var scoreText: Label = $ScoreText
	var totalScoreText: Label = $TotalScoreText
	
	SaveLoad.SaveFileData.points += points
	SaveLoad.SaveFileData.accArray.append(_accuracy)
	SaveLoad.resetAccuracy()
	SaveLoad.SaveFileData.totalOrders += totalOrders
	SaveLoad._save()
	
	print("\n\n-- Stats --------")
	print("\nPoints Earned: %d" % points)
	print("\nTotal Points: %d\n\n" % SaveLoad.SaveFileData.points)
	
	print("Accuracy: %.2f%%" % _accuracy)
	
	if _accuracy <= -25:
		bigText.text = "HOW THE FUCK DID YOU DO THAT"
		bigText.add_theme_color_override("font_color", Color.RED)
	elif _accuracy <= 15:
		bigText.text = "Go fuck yourself and then go die"
		bigText.add_theme_color_override("font_color", Color.RED)
	elif _accuracy <= 25:
		bigText.text = "You suck!"
		bigText.add_theme_color_override("font_color", Color.RED)
	elif _accuracy <= 70:
		bigText.text = "...Really?"
		bigText.add_theme_color_override("font_color", Color.CHOCOLATE)
	elif _accuracy <= 95:
		bigText.text = "Good Job!"
		bigText.add_theme_color_override("font_color", Color.GREEN_YELLOW)
	else:
		bigText.text = "Amazing!!!"
		bigText.add_theme_color_override("font_color", Color.PALE_GOLDENROD)
	
	scoreText.text = "Points Earned: %d" % points
	totalScoreText.text = "Total Points: %d" % SaveLoad.SaveFileData.points
	accuracyText.text = "Accuracy: %.2f%%" % _accuracy
