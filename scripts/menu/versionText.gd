extends RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _mouseEntered() -> void:
	self.text="[u]v1.1"


func _mouseExited() -> void:
	self.text="v1.1"
