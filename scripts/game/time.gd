extends Control
@onready var timeBar: ProgressBar = $TimeBar
@onready var timer: Timer = $Timer
var time:float
var waitTime:float
var barPercent:float

var isGameComplete:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()
	waitTime = timer.wait_time
	
	var mainNode = $"../.."
	mainNode.connect("orderCompleted", onComplete)
	mainNode.connect("gameCompleted", onFinished)


func onFinished():
	isGameComplete = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if isGameComplete: return
	
	time = snapped(timer.time_left, 0.01)
	barPercent = 100 - ((time/waitTime) * 100)
	timeBar.value = barPercent

func onComplete():
	timer.start()

func timeComplete() -> void:
	pass # Replace with function body.
