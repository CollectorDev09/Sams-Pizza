class_name Main extends Node2D

@onready var customerSprite:AnimatedSprite2D = $BG/Customer
@onready var chatItem:AnimatedSprite2D = $BG/ChatItem
@onready var totalText:Label = get_node("MainHUD/TotalText")
@onready var pointsText: Label = $MainHUD/PointsText
@onready var HUD:CanvasLayer = $MainHUD
@onready var customersLeft:Label = $MainHUD/CustomersText
@onready var time: Control = $MainHUD/Time

signal orderCompleted
signal gameCompleted
signal scoreCalculated

var isTimeout:bool = false

var total = 0.00
var points:int = 0
var orderAccuracy:float

# Items that will be on the menu
var cheesePizza = BaseItem.new()
var pepperoniPizza = BaseItem.new()
var soda = BaseItem.new()

var menu:Array[BaseItem] = [cheesePizza, pepperoniPizza, soda]

var itemArray:Array[BaseItem]
var requestArray = [""]

var random = RandomNumberGenerator.new()
var randomNum

var currentCustomer:Customer

@warning_ignore("narrowing_conversion")
var totalCustomers:int = random.randf_range(14, 20)
var totalOrders = 0
var correctOrders = 0

@onready var finishButton: Button = $MainHUD/FinishButton

# Intializer functions
func _ready() -> void:
	Stats.getAccuracy(float(correctOrders), float(totalOrders))
	SaveLoad._load()
	points = 0
	
	# finishButton.connect("pressed", orderComplete)
	# time.connect("timeCompleted", orderTimeout)
	connect("scoreCalculated", continueGame)
	
	currentCustomer = Customer.new()
	customersLeft.text = "Customers Left: %d" % totalCustomers
	pointsText.text = "Points: %d" % points
	
	cheesePizza.setPrice(8)
	pepperoniPizza.setPrice(8.50)
	soda.setPrice(2.50)
	
	cheesePizza.setName("Cheese Pizza")
	pepperoniPizza.setName("Pepperoni Pizza")
	soda.setName("Soda")
	
	newCustomer()

func newCustomer():
	itemArray.clear()
	requestArray.clear()
	total = 0
	
	currentCustomer.initCustomer(menu)
	customerSprite.play(currentCustomer.customerName)
	chatItem.play(currentCustomer.orderID)
	
	randomNum = random.randi() % 2
	
	print("\n")

# Scoring Functions
func calculateSatisfaction(accuracy:float, timePercent:float, orderType:String):
	var satisfaction:float = (timePercent * 0.4) + (accuracy * 0.6)
	
	print(accuracy)
	print(timePercent)
	print(satisfaction)
	
	calculateScore(satisfaction, orderType)

func calculateScore(satisfaction:float, orderType:String):
	match orderType:
		"Correct":
			points += (100 * currentCustomer.order.size()) + int(satisfaction)
			correctOrders += 1
		"Incorrect":
			points -= (100 * currentCustomer.order.size()) - int(satisfaction)
		"Unfinished":
			points -= 125 * currentCustomer.order.size()
	
	scoreCalculated.emit()

func continueGame():
	itemArray.clear()
	HUD.updateItemsText(itemArray)
	total = 0
	totalText.text = "Total: $%.2f" % total
	
	totalOrders += 1
	totalCustomers -= 1
	customersLeft.text = "Customers Left: %d" % totalCustomers
	pointsText.text = "Points: %d" % points
	
	orderAccuracy = Stats.getAccuracy(float(correctOrders), float(totalOrders))
	
	if (totalCustomers > 0):
		newCustomer()
		orderCompleted.emit()
	else:
		$StatsHUD.complete(points, totalOrders, orderAccuracy)
		gameCompleted.emit()

# Order Functions
func addItem(itemName:String):
	if (itemArray.size() == 3): return
	
	var daItem: BaseItem
	daItem = get(itemName)
	itemArray.append(daItem)
	
	total += daItem.itemPrice
	totalText.text = "Total: $%.2f" % total
	
	HUD.updateItemsText(itemArray)

func clearItems():
	itemArray.clear()
	total = 0
	totalText.text = "Total: $%.2f" % total
	
	HUD.updateItemsText(itemArray)

func removeItem() -> void:
	if itemArray.size() == 0:
		print("Too Small")
		return
	
	total -= itemArray.back().itemPrice
	totalText.text = "Total: $%.2f" % total
	itemArray.pop_back()
	
	HUD.updateItemsText(itemArray)

# Misc Functions
func round_to_dec(num,digit):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

func gotoMenu():
	if get_tree():
		get_tree().change_scene_to_file("res://scenes/menu.tscn")

func buttonDown() -> void:
	SFX.playSound(SFX.press)

func buttonUp() -> void:
	SFX.playSound(SFX.release)
