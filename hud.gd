extends Control

@onready var lifeBar: TextureProgressBar = $lifeBar
@onready var startMenu: TextureProgressBar = $lifeBar
@onready var mainMenu: TextureProgressBar = $lifeBar
@onready var leftBar: TextureProgressBar = $gaugeBarLeft
@onready var heartBar: TextureProgressBar = $gaugeBarHeart
@onready var rightBar: TextureProgressBar = $gaugeBarRight
@export var gaugeRatio: float = 0.5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	heartBar.value = 0
	leftBar.value = 0
	rightBar.value = 0
	heartBar.max_value = 100
	leftBar.max_value = 100
	rightBar.max_value = 100
pass


# change _delta to delta if parameter USED
func _process(_delta: float) -> void:
	heartBar.value += gaugeRatio;
	leftBar.value += gaugeRatio;
	rightBar.value += gaugeRatio;
	pass
