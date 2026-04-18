extends Node3D

var conversar: bool
var conversando:bool

enum estado  {conversa, batalhando, morto}
var state = estado.conversa
@export var queméessebicho:Array
var alvo
@onready var arma: Marker3D = $"sistema de batalha/Marker3D"
@export var projetil_cena: PackedScene

var pode_atirar = false
@export var distancia_de_combate: float = 5.0
var morto = false
var embatalha = false
var vida = 10
var inimigo = false

func _ready() -> void:
	
	pass
func _process(delta: float) -> void:
	
	if state == estado.conversa and batalha_global.batalha_acontecendo == true and inimigo:
		preparar_batalha()
	if state == estado.batalhando and morto == true:
		state = estado.morto
		pass
	match state:
		estado.conversa:
			if Input.is_action_just_pressed("ação") and conversar:
				telas_global.conversas = true
			pass
		
		estado.batalhando:
			if alvo != null:
				preparar_batalha()
				var posicao_alvo_corpo = Vector3(alvo.global_position.x, global_position.y, alvo.global_position.z)
				look_at(posicao_alvo_corpo, Vector3.UP)
				arma.look_at(alvo.global_position, Vector3.UP)
			if pode_atirar and inimigo:
				atirar()
				pass
		pass

func _on_area_de_interação_body_entered(body: Node3D) -> void:
	if state == estado.conversa and body.name == ("player"):
		conversar = true
		alvo = body
	if body.name == ("player"):
		inimigo == true
	pass 


func _on_area_saiu_body_exited(body: Node3D) -> void:
	if state == estado.conversa:
		telas_global.conversas = false
		conversar = false
	pass 


func _on_area_de_interação_body_exited(body: Node3D) -> void:
	if state == estado.conversa:
		conversar = false
	pass # Replace with function body

func atirar():
	pode_atirar = false
	var tiro = projetil_cena.instantiate()
	get_tree().root.add_child(tiro)
	tiro.global_transform = arma.global_transform
	await get_tree().create_timer(5.0).timeout
	pode_atirar = true
	pass

func preparar_batalha():
	batalha_global.batalha_acontecendo = true
	embatalha = true
	state = estado.batalhando
	if alvo:
		var direcao = (alvo.global_position - global_position).normalized()
		
		var nova_posicao = global_position + (direcao * distancia_de_combate)
		nova_posicao.y = alvo.global_position.y 
		
		alvo.global_position = nova_posicao
	
	await get_tree().create_timer(2.5).timeout
	pode_atirar = true

func derrotado():
	batalha_global.batalha_acontecendo = false
	laboratorio_global.bichos_desbloqueados.append(queméessebicho[0])
	print(laboratorio_global.bichos_desbloqueados)
	morto = true
	queue_free()
	pass


func _on_area_dano_area_entered(area: Area3D) -> void:
	if area.is_in_group("ataque_player"):
		preparar_batalha()
		vida -= 1 
		if vida <= 0:
			morto = true
			derrotado()
	pass # Replace with function body.
