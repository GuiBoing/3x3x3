extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_start_pressed() -> void:
	print("teste")
	var error = get_tree().change_scene_to_file("res://main.tscn")
	print(error)
pass


func _on_button_exit_pressed() -> void:
	get_tree().quit()
