extends CharacterBody2D

# Velocidad de movimiento en píxeles por segundo (p/s)
var speed = 50 
var direction = Vector2.ZERO # Almacena la dirección de la entrada
var texto_on = false

func _physics_process(_delta: float) -> void:
	if(!texto_on):
		direction = Input.get_vector("tecla_a", "tecla_d", "tecla_w", "tecla_s")
		
		# 1. Aplicar la dirección a la velocidad
		if direction != Vector2.ZERO:
			# Normalizar para evitar que la diagonal sea más rápida
			velocity = direction.normalized() * speed 
			
			# 2. Reproducir la animación basada en la dirección
			# (Ajustar esto a tus nombres de animación: walk_up, walk_down, etc.)
			if direction.y < 0:
				$AnimationPlayer.play("walk_up")
			elif direction.y > 0:
				$AnimationPlayer.play("walk_down")
			elif direction.x < 0:
				$AnimationPlayer.play("walk_left")
			elif direction.x > 0:
				$AnimationPlayer.play("walk_right")
	else:
		# Si no hay entrada, la velocidad es cero y reproduce la animación de 'idle'
		velocity = Vector2.ZERO
		# Podrías agregar aquí lógica para el 'idle' (ej: $AnimationPlayer.play("idle_down"))

	# move_and_slide() usa la propiedad 'velocity' y mueve el cuerpo
	move_and_slide() 
	
	# Lógica de interacción (manteniendo tu tecla_x)
	if Input.is_action_just_pressed("tecla_x"):
		$"../Mapa/Portal"._interactuar()
		Gamelogic.procesar_texto()
