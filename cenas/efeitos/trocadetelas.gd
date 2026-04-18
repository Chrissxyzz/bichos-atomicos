extends Control

@onready var color_rect = $ColorRect

func _ready():
	# Começa invisível ou com escala zero
	color_rect.scale = Vector2.ZERO
	color_rect.pivot_offset = color_rect.size / 2 # Garante o crescimento centralizado

func fade_in_out(duration: float = 0.5):
	var tween = create_tween()
	
	# Transição de "Crescer" (Aparecer)
	tween.tween_property(color_rect, "scale", Vector2.ONE, duration)\
		.set_trans(Tween.TRANS_QUINT)\
		.set_ease(Tween.EASE_OUT)
	
	# Pequena pausa no meio se desejar
	tween.tween_interval(0.1)
	
	# Transição de "Diminuir" (Desaparecer)
	tween.tween_property(color_rect, "scale", Vector2.ZERO, duration)\
		.set_trans(Tween.TRANS_QUINT)\
		.set_ease(Tween.EASE_IN)
