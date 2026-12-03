extends Node2D
@onready var Hud = get_parent().get_node("Hud")

enum SIDE {
	LEFT,
	RIGHT,
	CENTER
}

@onready var animation: AnimationPlayer = $animated
@onready var hp: Label = $hp
@onready var gauge: TextureProgressBar = $TextureProgressBar
@export var gaugeEnemyRatio: float = 0.3


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.play("EnemyIdle");
	gauge.value = 0;
	gauge.max_value = 100;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame. remove underscore _ from DELTA if used 
func _process(_delta: float) -> void:
	gauge.value += gaugeEnemyRatio;
	if (Hud.rightBar.value + Hud.leftBar.value + Hud.heartBar.value) >= 125 && gauge.value == 100:
		var rngAtk = randf();
		if rngAtk < 0.44:
			attack(SIDE.LEFT)
		elif rngAtk >= 0.44 && rngAtk <= 0.88:
			attack(SIDE.RIGHT)
		else:
			attack(SIDE.CENTER)
	pass


func attack(side: SIDE):
	match side:
		SIDE.LEFT:
			print("Attacking left")
			animation.play("EnemyAtackLeft")
			
		SIDE.RIGHT:
			print("Attacking right")
			animation.play("EnemyAtackRight")
			
		SIDE.CENTER:
			print("Attacking center")
			animation.play("EnemyAtackCenter")
			
	gauge.value = 0;
	
	await animation.animationFinished

	animation.play("EnemyIdle");


	pass
