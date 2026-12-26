extends Control

@onready var main: Main = $"../.."
var customerOrder:Array[BaseItem]
var currentItems:Array[BaseItem]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	customerOrder = main.currentCustomer.order
	currentItems = main.itemArray


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func processOrder(timeLeft:float, order:Array[BaseItem] = customerOrder, items:Array[BaseItem] = currentItems):
	pass
