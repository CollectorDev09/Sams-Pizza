extends Node
@onready var gameStats: GameStats = $"../StatsHUD"

@onready var main: Main = $".."
@onready var time: Control = $"../MainHUD/Time"
@onready var finishButton: Button = $"../MainHUD/FinishButton"
var customerOrder:Array[BaseItem]
var currentItems:Array[BaseItem]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	time.connect("timeCompleted", readyToProcess)
	finishButton.connect("pressed", readyToProcess)


func readyToProcess():
	currentItems = main.itemArray
	
	customerOrder = main.currentCustomer.order
	processOrder((time.time/time.waitTime) * 100)

func processOrder(timeLeft:float, order:Array[BaseItem] = customerOrder, items:Array[BaseItem] = currentItems):
	print("Processing Order\n")
	
	var orderType:String = ""
	
	if (currentItems.size() == 0 and not timeLeft == 0):
		print("No Items to Process")
		return
	
	var arraysAreSame:bool = true
	var correct:float = 0
	
	for item in order:
		if !items.has(item) and arraysAreSame:
			arraysAreSame = false
		else:
			correct += 1
		
	if not items.size() == order.size():
		arraysAreSame = false
	
	var total = float(items.size())
	var _accuracy = gameStats.getAccuracy(correct, total)
	
	if timeLeft == 0: 
		print("Order Type: Unfinished")
		orderType = "Unfinished"
	elif (arraysAreSame):
		print("Order Type: Correct")
		orderType = "Correct"
	else:
		print("Order Type: Incorrect")
		orderType = "Incorrect"
	
	main.calculateSatisfaction(_accuracy, timeLeft, orderType)
