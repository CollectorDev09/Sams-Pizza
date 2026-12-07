@tool
class_name Paint
extends Button

@export var id: StringName
@export_color_no_alpha var color: Color

func _ready() -> void:
	if not Engine.is_editor_hint():
		print(SaveLoad.SaveFileData.paint_found)
		self_modulate = color
		if SaveLoad.SaveFileData.paint_found.has(id):
			disabled = true
			visible = false
			mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		self_modulate = color


func _on_pressed() -> void:
	if not Engine.is_editor_hint():
		disabled = true
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		var tween: Tween = get_tree().create_tween()
		var final_color: Color = color
		final_color.a = 0
		tween.tween_property(self, "self_modulate", final_color, 2)
		SaveLoad.SaveFileData.paint_found.append(id)
		SaveLoad._save()
