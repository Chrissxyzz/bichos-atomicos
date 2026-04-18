extends Button

@export var ir_para_labolatorio:bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass

func _on_pressed() -> void:
	if ir_para_labolatorio:
		$"..".global_position.x = -1156.0
		pass
	if !ir_para_labolatorio:
		$"..".global_position.x = 0
		
	pass # Replace with function body.
