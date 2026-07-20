extends Area2D

class_name Ufo

signal bombcheck

@export var speed = 250
@export var vspeed = 0
@onready var sprite_2d = $Sprite2D
@onready var ufo_shooting = $UfoShooting
@onready var explosion = $Explosion
@onready var bombget = $Bombget
var bomb_scene = preload("res://Cenas/bomb.tscn")
var ufo_explosion = preload("res://Assets Space Invades/Ufo/Bomb.png")
var can_player_shoot = false
var spark_scene = preload("res://Cenas/bomb.tscn")


func _process(delta):
	position.x -= speed * delta
	position.y += vspeed * delta

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()


func _on_area_entered(area):
	if area is Laser:
		can_player_shoot = true
		ufo_shooting.queue_free()
		explosion.play()
		bombget.play()
		speed = 0
		vspeed = 70
		sprite_2d.texture = ufo_explosion
		await get_tree().create_timer(2).timeout
		queue_free()

func _input(event):
	if Input.is_action_just_pressed("bomb") && can_player_shoot:
		var spark = spark_scene.instantiate() as Spark
		get_tree().root.add_child(spark)
