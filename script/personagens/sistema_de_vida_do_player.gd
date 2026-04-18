extends Node3D



func _ready() -> void:
	dados_player_global.vida_atual = dados_player_global.vida_max
	pass 



func _process(delta: float) -> void:
	
	pass

func atualizar_vida():
	$ProgressBar.value = dados_player_global.vida_atual
	if $ProgressBar.value <= 0:
		morrer()
		pass
	pass

func morrer():
	
	get_tree().quit()
	pass
