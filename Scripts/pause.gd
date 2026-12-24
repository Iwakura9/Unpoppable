extends CanvasLayer

func _ready() -> void:
	# O renderizador do Vita não suporta shaders: escurece em vez de deixar cinza.
	if OS.has_feature("vita"):
		$Gray.material = null
		$Gray.color = Color(0, 0, 0, 0.6)

# Esc / Start pausa/despausa e deixa a tela em tons de cinza.
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused
		get_viewport().set_input_as_handled()
