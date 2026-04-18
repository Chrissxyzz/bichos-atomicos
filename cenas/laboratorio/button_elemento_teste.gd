extends Button

@export var elemento:Array 
var elemento_trasmição 

func _ready() -> void:
	print(elemento_trasmição)
	modulate = Color(0.0, 0.0, 0.0, 1.0)
	elemento_trasmição = elemento[0]
	pass 

func _process(delta: float) -> void:
	
	atualizar_cor()
	pass


func atualizar_cor():
	if elemento_trasmição in laboratorio_global.bichos_desbloqueados:
		modulate = Color(123.689, 123.689, 123.689, 1.0)
		
		pass
	pass


func _on_pressed() -> void:
	if elemento_trasmição in laboratorio_global.bichos_desbloqueados:
		laboratorio_global.lista.append(elemento[0])
		$"../../../..".fabricar()
	pass # Replace with function body.
