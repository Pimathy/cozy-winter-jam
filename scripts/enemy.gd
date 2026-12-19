extends CharacterBody2D

@onready var player = get_parent().get_node("Tree") # replace with player node in the game 
@onready var icon = $AnimatedSprite2D

const ENEMY_SPEED = 50

signal dead

func _physics_process(delta):	
	var direction = global_position.direction_to(player.global_position)
	
	var angle = direction.angle()
	icon.rotation = angle
	
	velocity = direction * ENEMY_SPEED
	move_and_slide()

func die():
	queue_free()
	dead.emit(self)
