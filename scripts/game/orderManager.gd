extends Control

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
	processOrder(time.remaining)

func processOrder(timeLeft:float, order:Array[BaseItem] = customerOrder, items:Array[BaseItem] = currentItems):
	print("Processing Order\n")
	
	if timeLeft == 0: 
		print("Order Type: Unfinished")
		return
	
	if (currentItems.size() == 0):
		print("No Items to Process")
		return
	
	var arraysAreSame:bool = true
		
	for item in order:
		if !items.has(item) and arraysAreSame:
			arraysAreSame = false
		
	if not items.size() == order.size():
		arraysAreSame = false
		
	if (arraysAreSame):
		print("Order Type: Correct")
	else:
		print("Order Type: Incorrect")
