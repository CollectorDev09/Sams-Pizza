class_name Main extends Node2D

@onready var customerSprite:AnimatedSprite2D = $BG/Customer
@onready var chatItem:AnimatedSprite2D = $BG/ChatItem
@onready var totalText:Label = get_node("MainHUD/TotalText")
@onready var HUD:CanvasLayer = $MainHUD
@onready var customersLeft:Label = $MainHUD/CustomersText
@onready var time: Control = $MainHUD/Time

signal orderCompleted
signal gameCompleted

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
var totalCustomers:int = random.randf_range(5, 20)
var totalOrders = 0
var correctOrders = 0

@onready var finishButton: Button = $MainHUD/FinishButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Stats.getAccuracy(float(correctOrders), float(totalOrders))
	SaveLoad._load()
	points = 0
	
	finishButton.connect("pressed", orderComplete)
	time.connect("timeCompleted", orderTimeout)
	
	currentCustomer = Customer.new()
	customersLeft.text = "Customers Left: %d" % totalCustomers
	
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

func round_to_dec(num,digit):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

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


func finishOrder(_isTimeout:bool) -> void:
	if _isTimeout:
		points -= 800 * currentCustomer.order.size()
		print("Timeout")
	else:
		if (itemArray.size() == 0):
			print("WHY ARE THERE NO ITEMS. TRY AGAIN")
			return
		
		var arraysAreSame:bool = true
		
		for item in currentCustomer.order:
			if !itemArray.has(item) and arraysAreSame:
				arraysAreSame = false
		
		if not itemArray.size() == currentCustomer.order.size():
			arraysAreSame = false
		
		if (arraysAreSame):
			correctOrders += 1
			points += 400 * itemArray.size()
			print("You got it right")
		else:
			points -= 400 * itemArray.size()
			print("You got it wrong")
	
	totalOrders += 1
	orderAccuracy = Stats.getAccuracy(float(correctOrders), float(totalOrders))
	
	totalCustomers -= 1
	customersLeft.text = "Customers Left: %d" % totalCustomers
	
	itemArray.clear()
	HUD.updateItemsText(itemArray)
	total = 0
	totalText.text = "Total: $%.2f" % total
		
	if (totalCustomers > 0):
		newCustomer()
		orderCompleted.emit()
	else:
		$StatsHUD.complete(points, totalOrders, orderAccuracy)
		gameCompleted.emit()

func orderTimeout():
	# points -= 800 * currentCustomer.order.size()
	finishOrder(true)

func orderComplete():
	# points -= 800 * currentCustomer.order.size()
	finishOrder(false)

func gotoMenu():
	if get_tree():
		get_tree().change_scene_to_file("res://scenes/menu.tscn")

func buttonDown() -> void:
	SFX.playSound(SFX.press)

func buttonUp() -> void:
	SFX.playSound(SFX.release)
