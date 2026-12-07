extends Control
@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var button_title: Button = $ButtonTitle
@onready var eyeopen: AnimatedSprite2D = $AnimationPlayer/AnimatedSprite2D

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
	
func _on_button_title_pressed():
	get_node("AnimationPlayer/AnimatedSprite2D").play("eyeopen")


func _on_button_title_button_down() -> void:
	$ButtonTitle.visible = false
