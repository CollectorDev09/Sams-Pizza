extends Node

var time = Time.get_time_dict_from_system()


func getCurrentHour() -> int:
	time = Time.get_time_dict_from_system()
	
	return time.hour
