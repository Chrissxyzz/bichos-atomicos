extends Button

@export var elemento:Array


func _ready() -> void:
	modulate = Color(0.0, 0.0, 0.0, 1.0)
	pass 



func _process(delta: float) -> void:
	atualizar_cor()
	$"../../elemento-atual_icon"
	pass


func _on_pressed() -> void:
	laboratorio_global.elemento_atual = elemento[0]
	pass 

func atualizar_cor():
	if elemento[0] in laboratorio_global.bichos_desbloqueados:
		modulate = Color(0.472, 0.472, 0.472, 1.0)
		pass
	pass
