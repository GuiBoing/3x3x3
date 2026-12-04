extends Node2D
#@export var GamerScene: PackedScene

@onready var leftSprite: AnimatedSprite2D = $Left/AnimatedSprite2D;
@onready var rightSprit: AnimatedSprite2D = $Right/AnimatedSprite2D;
@onready var heartSprite: AnimatedSprite2D = $Heart/AnimatedSprite2D;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
# change _delta to delta if parameter USED
func _process(_delta: float) -> void:
	pass


func playAnimationLeft() -> void:
	#leftSprite.show();
	if !leftSprite.is_playing():
		leftSprite.play("GENERIC");
	#leftSprite.hide();
	pass

func playAnimationRight() -> void:
	#rightSprit.show();
	if !rightSprit.is_playing():
		rightSprit.play("GENERIC");
	#rightSprit.hide();
	pass

func playAnimationHeart() -> void:
	#heartSprite.show();
	if !heartSprite.is_playing():
		heartSprite.play("new_animation");
	#heartSprite.hide();
	pass
