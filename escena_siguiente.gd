
extends Node2D

func _ready() -> void:
	$Interfaz/HojaOverlay.visible = false


func _input(event: InputEvent) -> void:
	# Salir del juego con ESC
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()

	# Cerrar la hoja al hacer clic fuera del documento
	if $Interfaz/HojaOverlay.visible:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

				var documento = $Interfaz/HojaOverlay/Documento

				var posicion_raton = get_viewport().get_mouse_position()

				var posicion_local = documento.get_global_transform_with_canvas().affine_inverse() * posicion_raton

				var dentro_documento = Rect2(Vector2.ZERO, documento.size).has_point(posicion_local)

				if not dentro_documento:
					$Interfaz/HojaOverlay.visible = false


func _on_papel_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			$Interfaz/HojaOverlay.visible = true

func _on_ordenador_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			get_tree().change_scene_to_file("res://ordenadorprueba.tscn")
