extends CharacterBody3D


var SPEED = 5.0
var JUMP_VELOCITY = 4.5

enum estado  {normal, batalhando, morto}
var state = estado.normal
var inimigo_atual

@export var trun_vel = 7.57
var num_retocao = deg_to_rad(0)
var andando = false

@onready var body: CSGBox3D = $body

func _physics_process(delta: float) -> void:
	
	match state:
		estado.normal:
			rotacao_normal()
			pass
		
		estado.batalhando:
			rotacao_batalha()
			pass
	if telas_global.no_laboratorio == false or telas_global.conversas == false:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta
		# Handle jump.
		if Input.is_action_just_pressed("pulo") and is_on_floor():
			velocity.y = JUMP_VELOCITY
		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var input_dir := Input.get_vector("esquerda", "direita", "frente", "tras")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)
		move_and_slide()




func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("ataque_inimigo"):
		dados_player_global.vida_atual -= dados_player_global.dano
		$"sistema de vida".atualizar_vida()
	pass # Replace with function body.

func rotacao_normal():
	if Input.is_action_just_pressed("frente"):
		body.rotation_degrees.y = 0
		if Input.is_action_pressed("esquerda"):
			body.rotation_degrees.y = 45
		elif Input.is_action_pressed("direita"):
				body.rotation_degrees.y = -45
		pass
	if Input.is_action_just_pressed("tras"):
		body.rotation_degrees.y = 180
		if Input.is_action_pressed("esquerda"):
			body.rotation_degrees.y = 135
		elif Input.is_action_pressed("direita"):
				body.rotation_degrees.y = -135
		pass
	if Input.is_action_just_pressed("direita"):
		body.rotation_degrees.y = -90
		pass
	if Input.is_action_just_pressed("esquerda"):
		body.rotation_degrees.y = 90
		pass
	
	pass

func rotacao_batalha():
	if inimigo_atual:
		var target_pos = inimigo_atual.global_position
		# Evita que o personagem incline para cima/baixo se o inimigo for alto
		target_pos.y = global_position.y 
		
		# Criamos uma transformação que olha para o inimigo
		var olhar_alvo = global_transform.looking_at(target_pos, Vector3.UP)
		
		# Novamente, usamos lerp para a rotação não ser um "teletransporte" visual
		global_transform.basis = global_transform.basis.slerp(olhar_alvo.basis, 0.2)
	pass


func _on_area_visao_batalha_body_entered(body: Node3D) -> void:
	inimigo_atual = body
	pass # Replace with function body.
