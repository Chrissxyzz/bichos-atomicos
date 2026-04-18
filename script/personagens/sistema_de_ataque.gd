extends Node3D

@export var bala: PackedScene
var pode_atirar = true
@onready var arma: Marker3D = $"../body/Marker3D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ataque"):
		atirar()
	pass

func atirar():
	pode_atirar = false
	var tiro = bala.instantiate()
	get_tree().root.add_child(tiro) 
	tiro.global_transform = arma.global_transform
	await get_tree().create_timer(5.0).timeout
	pode_atirar = true
	pass
	
