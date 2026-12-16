extends AudioStreamPlayer

const press = preload("res://sounds/KeyPress.wav")
const release = preload("res://sounds/KeyRelease.wav")

func playSound(sound: AudioStream, volume = 0.0):
	
	stream = sound
	volume_db = volume
	play()
