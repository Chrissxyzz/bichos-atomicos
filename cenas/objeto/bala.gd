extends Area3D

@export var velocidade = 10.0
@export var dano = 1
@export var inimigo = true

func _ready():
	
	dados_player_global.dano = dano
	await get_tree().create_timer(5.0).timeout
	queue_free()
	if inimigo == false:
		remove_from_group("ataque_inimigo")
		add_to_group("ataque_player")
	if inimigo == true:
		remove_from_group("ataque_player")
		add_to_group("ataque_inimigo")
		pass

func _physics_process(delta):
	translate(Vector3(0, 0, -velocidade * delta))


func _on_body_entered(body):
	
	if body.is_in_group("player"):
		queue_free()
		pass
