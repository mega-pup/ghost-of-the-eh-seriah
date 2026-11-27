extends Node2D

@export var data : obj
var d_a
@onready var sprites: AnimatedSprite2D = $sprites

func _ready() -> void:
	d_a = data.get_dialogue()
	print(d_a)
	sprites.sprite_frames = data.sprites
	sprites.play("default")
