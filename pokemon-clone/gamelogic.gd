extends Node

var is_dialog_active: bool = false
var text_container = null 
var txt_actual = 0 # Puede quedarse en 0 aquí, pero es CRÍTICO que se resetee a -1 en la función de inicio
var texto = [] 

func _ready() -> void:
	var nodes = get_tree().get_nodes_in_group("Text")
	if nodes.size() > 0:
		text_container = nodes[0]
	
func generar_texto(num):
	texto.clear()
	
	# 🛑 SOLUCIÓN: Resetear el índice a -1 para que la primera llamada a procesar_texto() lo suba a 0.
	txt_actual = -1
	is_dialog_active = true
	
	if not is_instance_valid(text_container):
		push_warning("El contenedor de texto es inválido. Imposible mostrar texto.")
		return

	text_container.get_node("BkgTexto").visible = true
	get_tree().get_nodes_in_group("Player")[0].texto_on = true
	
	match num:
		1:
			texto.append("Estas jugando a la Super Nintendo!")
			texto.append("Sera mejor marcharse.")
			
	# La llamada a procesar_texto() ahora mostrará texto[0]
	procesar_texto() 
	
func procesar_texto():
	txt_actual += 1
	
	if txt_actual < texto.size():
		var text_label = text_container.get_node("Texto")
		if is_instance_valid(text_label):
			text_label.text = texto[txt_actual]
		else:
			push_warning("ERROR: No se encontró el nodo Texto. ¿Está en la ruta correcta?")     
	else:
		# Si el índice se sale del tamaño del array, ocultamos el texto.
		hide_text()

func hide_text():
	is_dialog_active = false
	if is_instance_valid(text_container):
		text_container.get_node("BkgTexto").visible = false
		get_tree().get_nodes_in_group("Player")[0].texto_on = false
