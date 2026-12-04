extends Node2D

@onready var musica = $MusicaIntro
@onready var rectangulo = $Rectangulo
@onready var camara = $Camara

func _ready() -> void:
	musica.play()
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

	var tween = create_tween()
	tween.tween_property(rectangulo, "position:x", 2500, 35.0)

	await tween.finished
	get_tree().change_scene_to_file("res://EscenaSiguiente.tscn")

func _process(_delta: float) -> void:
	camara.global_position = rectangulo.global_position + (rectangulo.size / 2.0)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()
