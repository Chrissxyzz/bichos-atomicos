extends Control



func _ready() -> void:
	hide()
	telas_global.no_laboratorio = false

func _process(delta: float) -> void:
	if laboratorio_global.elemento_atual == "o":
		$"teste/criaturas/elemento-atual_icon".frame = 3
	if laboratorio_global.elemento_atual == "a":
		$"teste/criaturas/elemento-atual_icon".frame = 0
		pass
	if Input.is_action_just_pressed("labotario"):
		show()
		telas_global.no_laboratorio = true
	pass

func _on_button_sair_pressed() -> void:
	hide()
	telas_global.no_laboratorio = false
	pass # Replace with function body.

func fabricar():
	print(laboratorio_global.lista)
	var lista = laboratorio_global.lista
	
	if lista.count("o") >= 2 and lista.count("c") >= 1:
		laboratorio_global.bichos_desbloqueados.append("dc")
		print("dc")
		limpar_lista()
		pass
	if lista.count("o") >= 1 and lista.count("h") >= 2:
		laboratorio_global.bichos_desbloqueados.append("a")
		print("a")
		limpar_lista()
		pass
	pass

func limpar_lista():
	laboratorio_global.lista.clear()
	pass
