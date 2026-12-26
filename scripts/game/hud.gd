extends CanvasLayer
@onready var mainNode: Main = $".."
@onready var customersText: Label = $CustomersText

@onready var itemLabel: Label = $Items

func _ready() -> void:
	mainNode.connect("orderCompleted", updateCustomerText)

func updateCustomerText():
	#customersText
	pass

func updateItemsText(textArray: Array[BaseItem]) -> void:
	itemLabel.text = ""
	
	for item in textArray:
		itemLabel.text += "%s\n" % item.itemName
