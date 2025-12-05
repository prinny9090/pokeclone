extends Node2D

var cerca_ordenador := false
var cerca_consola := false

#Eventos con objetos interactuables
func _on_ordenador_body_entered(body):
	if body.name == "Player":
		cerca_ordenador = true

func _on_consola_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		cerca_consola = true

func _interactuar():
	if cerca_ordenador:
		pass
	elif cerca_consola:
		Gamelogic.generar_texto(1)


 
#eventos teleport
func _on_escalera_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"../../AnimationPlayer".play("FadeIn")
		await $"../../AnimationPlayer".animation_finished
		body.global_position = Vector2(120,288)
		$"../../AnimationPlayer".play("FadeOut")

func _on_salida_casa_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"../../AnimationPlayer".play("FadeIn")
		await $"../../AnimationPlayer".animation_finished
		body.global_position = Vector2(344,232)
		$"../../AnimationPlayer".play("FadeOut")

func _on_scubir_cuarto_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"../../AnimationPlayer".play("FadeIn")
		await $"../../AnimationPlayer".animation_finished
		body.global_position = Vector2(120,32)
		$"../../AnimationPlayer".play("FadeOut")

func _on_mi_casa_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"../../AnimationPlayer".play("FadeIn")
		await $"../../AnimationPlayer".animation_finished
		body.global_position = Vector2(104,392)
		$"../../AnimationPlayer".play("FadeOut")
