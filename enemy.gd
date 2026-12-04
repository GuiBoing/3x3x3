extends Node2D
@onready var Hud = get_parent().get_node("Hud")

enum SIDE {
	LEFT,
	RIGHT,
	CENTER
}


@export var en_actual_hp: int = 2;
@export var en_total_hp: int = 2;
@onready var animation: AnimationPlayer = $animated
@onready var label_hp: Label = $hp
@onready var gauge: TextureProgressBar = $TextureProgressBar
@export var gaugeEnemyRatio: float = 0.2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.play("EnemyIdle");
	gauge.value = 0;
	gauge.max_value = 100;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame. remove underscore _ from DELTA if used 
func _process(_delta: float) -> void:
	label_hp.text = "%s/%s" % [en_actual_hp, en_total_hp]
	if (Hud.rightBar.value + Hud.leftBar.value + Hud.heartBar.value) >= 125 && gauge.value == 100:
		var rngAtk = randf();
		if rngAtk < 0.44:
			attack(SIDE.LEFT)
		elif rngAtk >= 0.44 && rngAtk <= 0.88:
			attack(SIDE.RIGHT)
		else:
			attack(SIDE.CENTER)
	else:
		gauge.value += gaugeEnemyRatio;

	pass


func attack(side: SIDE):
	gauge.value = 0;
	match side:
		SIDE.LEFT:
			print("Attacking left")
			animation.play("EnemyAttack")
			
			
		SIDE.RIGHT:
			print("Attacking right")
			animation.play("EnemyAttack")
			
			
		SIDE.CENTER:
			print("Attacking center")
			animation.play("EnemyAttack")
			
			
	await get_tree().create_timer(1.8).timeout
	Hud.lifeBar.value -= 1;
	await animation.animation_finished
	animation.play("EnemyIdle");

	pass
