extends Node2D
#@export var GamerScene: PackedScene

@onready var leftSprite: AnimatedSprite2D = $Left/AnimatedSprite2D;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func playAnimationLeft() -> void:
	#leftSprite.show();
	if !leftSprite.is_playing():
		leftSprite.play("GENERIC");
	#leftSprite.hide();
	pass
