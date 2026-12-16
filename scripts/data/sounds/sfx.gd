extends AudioStreamPlayer

const press = preload("uid://clln0h12wjdjk")
const release = preload("uid://bjc0peellky3u")

func playSound(sound: AudioStream, volume = 0.0):
	
	stream = sound
	volume_db = volume
	play()
