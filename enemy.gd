extends Node2D
@onready var Hud = get_parent().get_node("Hud")
@onready var Main = get_parent()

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
	print(Main)
	animation.play("EnemyIdle");
	gauge.value = 0;
	gauge.max_value = 100;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame. remove underscore _ from DELTA if used 
func _process(_delta: float) -> void:
	label_hp.text = "%s/%s" % [en_actual_hp, en_total_hp]
	
	if en_actual_hp <= 0:
		Main.EnemyKilled();
	gauge.value += gaugeEnemyRatio;
	pass


func attack(side: SIDE):
	if (Hud.rightBar.value + Hud.leftBar.value + Hud.heartBar.value) >= 125 && gauge.value == 100:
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
		await get_tree().create_timer(1.5).timeout
		Hud.lifeBar.value -= 1;
		gauge.value = 0;
		await get_tree().create_timer(0.9).timeout
		animation.play("EnemyIdle");

	pass
