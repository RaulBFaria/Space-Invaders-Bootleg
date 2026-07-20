extends Area2D

class_name Spark

var can_player_shoot = false
@onready var okuu = $Okuu
@onready var spellcard = $Spellcard
@onready var masterspark = $Masterspark

@onready var sprite_2d = $Sprite2D
@onready var animation_player = $AnimationPlayer
@onready var collision_shape_2d = $CollisionShape2D


func _ready():
	sprite_2d.visible = true
	animation_player.play("nuke")
	spellcard.play()
	okuu.play()
	masterspark.play()
	can_player_shoot = false
	await animation_player.animation_finished
	collision_shape_2d.disabled = false
