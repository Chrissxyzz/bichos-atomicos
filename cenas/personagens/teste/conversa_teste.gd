extends Control

var _step: float = 0.05

var _id: int = 0
var data: Dictionary = {}

@export var _name: Label = null
@export var _dialog: RichTextLabel = null
@export var _faceset : Sprite2D= null

@export var escolha_certa:Array
@export var escolhas:Array
@export var efeito:Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sair()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if telas_global.conversas == true:
		aparecer()
	if  telas_global.conversas == false:
		sair()
	pass


func aparecer():
	show()
	telas_global.conversas = true

func sair():
	hide()
	telas_global.conversas = false


func _on_button_pressed() -> void:
	
	sair()
	pass # Replace with function body.


func _iniciar_dialogo():
	$VBoxContainer/Button.text = escolhas[0]
	$VBoxContainer/Button2.text = escolhas[1]
	
	pass


func _on_escolha_but_1_pressed() -> void:
	batalha_global.batalha_acontecendo = true
	efeito.fade_in_out(0.2)
	sair()
	pass # Replace with function body.
