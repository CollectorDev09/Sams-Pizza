extends Control
@onready var timeBar: ProgressBar = $TimeBar
@onready var timer: Timer = $Timer
@onready var mainNode = $"../.."

var time:float
var waitTime:float
var barPercent:float

var remaining:float

var isGameComplete:bool = false

signal timeCompleted

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = 4
	timer.start()
	print(timer.wait_time)
	waitTime = timer.wait_time
	
	mainNode.connect("orderCompleted", onComplete)
	mainNode.connect("gameCompleted", onFinished)


func onFinished():
	isGameComplete = true
	timer.stop()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if isGameComplete: return
	
	time = snapped(timer.time_left, 0.01)
	barPercent = 100 - ((time/waitTime) * 100)
	timeBar.value = barPercent
	
	remaining = 100 - barPercent

func onComplete():
	if mainNode.totalOrders > 8:
		timer.wait_time = 1.823
	if mainNode.totalOrders > 6:
		timer.wait_time = 2.202
	if mainNode.totalOrders > 5:
		timer.wait_time = 2.425
	elif mainNode.totalOrders > 3:
		timer.wait_time = 2.684
	elif mainNode.totalOrders > 2:
		timer.wait_time = 3.15
	elif mainNode.totalOrders > 1:
		timer.wait_time = 3.725
	else:
		timer.wait_time = 4
	
	print(timer.wait_time)
	timer.start()

func timeComplete() -> void:
	timeCompleted.emit()
	timer.start()


func pause() -> void:
	timer.paused = not timer.paused
	print(timer.paused)
