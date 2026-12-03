extends Node2D
@onready var Hud = get_parent().get_node("Hud")

@onready var enemy: AnimatedSprite2D = $animated
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy.play("EnemyIdle");
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame. remove underscore _ from DELTA if used 
func _process(_delta: float) -> void:

	if (Hud.rightBar.value + Hud.leftBar.value + Hud.heartBar.value) >= 300.0:
		atackLeft();
	elif enemy.is_playing(): # bugado esse trecho
		enemy.play("EnemyIdle");
	pass


func atackLeft():
	enemy.play("EnemyAtackLeft");
	pass
