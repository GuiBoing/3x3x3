extends Node2D
@onready var gamer = $Gamer;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startGame()
	pass # Repla_ce with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_released("action-right"):
		print("action-right")
		#gamer.playAnimationRight();
		null;
	if Input.is_action_just_released("action-left"):
		print("action-left")
		#gamer.playAnimationLeft();
		null;
	if Input.is_action_just_released("action-heart"):
		print("action-heart")
		#gamer.playAnimationHeart();
		null;
	pass
	
func startGame() -> void:
	print("teste");

	
	pass
		
