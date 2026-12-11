extends Control

@onready var musica = $MusicaMenu

func _ready() -> void:
	# Conectamos el clic de cada botón con su acción
	$VBoxContainer/Boton_Nuevo_Juego.pressed.connect(_al_pulsar_nuevo_juego)
	$VBoxContainer/BotonSalir.pressed.connect(_al_pulsar_salir)

	# Reproducimos la música del menú
	musica.play()

func _al_pulsar_nuevo_juego() -> void:
	# Cambia la pantalla actual por tu escena de las dos salas
	get_tree().change_scene_to_file("res://Mundo.tscn")

func _al_pulsar_salir() -> void:
	# Cierra el juego
	get_tree().quit()
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()
