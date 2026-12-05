extends Node2D
@onready var gamer = $Gamer;
@onready var Hud = $Hud
@onready var Enemy = $Enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startGame()
	pass # Repla_ce with function body.


# change _delta to delta if parameter USED
func _process(_delta: float) -> void:

	if Hud.lifeBar.value <= 0:
		endGame();
	if Input.is_action_just_released("action-right") && Hud.rightBar.value == 100:
			execActionRight();
	if Input.is_action_just_released("action-left") && Hud.leftBar.value == 100:
			execActionLeft();
	if Input.is_action_just_released("action-heart") && Hud.heartBar.value == 100:
			execActionHeart();
	pass
	
func startGame() -> void:
	print("carreguei no main")
	Hud.lifeBar.value = 3
	pass

func endGame() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn");
	pass

func execActionRight() -> void:
	gamer.playAnimationRight();
	Hud.rightBar.value = 0;
	Enemy.en_actual_hp -=1;
	pass

func execActionLeft() -> void:
	gamer.playAnimationLeft();
	Hud.leftBar.value = 0;
	Enemy.en_actual_hp -=1;
	pass

func execActionHeart() -> void:
	gamer.playAnimationHeart();
	Hud.heartBar.value = 0;
	# Enemy.animation.pl
	pass


func EnemyKilled():
	get_tree().change_scene_to_file("res://main_menu.tscn");
	pass