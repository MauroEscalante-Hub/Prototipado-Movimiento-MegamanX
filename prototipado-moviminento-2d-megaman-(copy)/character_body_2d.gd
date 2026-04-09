extends CharacterBody2D

var velocidad: int = 200
var gravedad: int = -100
#no se si voy a usar esto pero al menos tengo el mapa ya

func _ready() -> void:

	
	pass 

func _physics_process(delta: float):
	var input_axis = Input.get_axis("Izquierda","Derecha")
	velocity.x = input_axis * velocidad
	move_and_slide()
	
	if Input.is_action_just_pressed("Saltar"):
			velocity.y = -velocidad
	
	pass
	
