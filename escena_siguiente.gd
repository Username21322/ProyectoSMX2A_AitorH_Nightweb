extends Node2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()


func _on_papel_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.


func _on_hoja_overlay_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.
