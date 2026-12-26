extends Control
@onready var timeBar: ProgressBar = $TimeBar
@onready var timer: Timer = $Timer
@onready var mainNode: Main = $"../.."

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
	print("Restarting Timer")
	timer.wait_time = 4
	
	timer.start()

func timeComplete() -> void:
	timeCompleted.emit()
	timer.start()


func pause() -> void:
	timer.paused = not timer.paused
	print(timer.paused)
