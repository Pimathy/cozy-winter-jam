extends CharacterBody2D

@onready var player = get_parent().get_node("Tree") # replace with player node in the game 
@onready var icon = $AnimatedSprite2D

const ENEMY_SPEED = 30
var answerQuestions = {
		"Christmas month ?": "December",
		"Santa\'s drink?": "Milk",
		"Santa\'s snack?": "Cookie",
		"Famous reindeer\'s name?": "Rudolph",
		"Makes Santa\'s toys?": "Elf",
		"Santa\'s color?": "Red",
		"Built from snow?": "Snowman",
		"Christmas day?": "25",
		"Hung on fireplace?": "Stocking",
		"At the top of christmas tree?": "Star"
	}
var text_file_path = "res://assets/texts/questions.txt"

signal dead

func _ready():
	icon.play("default")
	# answerQuestions = create_dict(text_file_path)
	set_question()

func _physics_process(_delta):	
	var direction = global_position.direction_to(player.global_position)
	
	var angle = direction.angle()
	icon.rotation = angle
	
	velocity = direction * ENEMY_SPEED
	move_and_slide()

func die_fail():
	icon.play("failed")
	await get_tree().create_timer(0.5).timeout
	queue_free()
	dead.emit(self)
	
func die_success():
	queue_free()
	dead.emit(self)
	
func get_answer():
	return answerQuestions[$Question.text].to_lower()

func set_question():
	$Question.text = pick_random(answerQuestions)

func pick_random(dict: Dictionary):
	return dict.keys().pick_random()

## Lit un fichier "question,réponse" (une paire par ligne)
## renvoie {question: réponse}
func create_dict(file_path):
	var dict = {}
	var file = FileAccess.open(file_path, FileAccess.READ)
	
	if !file:
		return dict
	
	while not file.eof_reached():
		var line = file.get_line().strip_edges()
		
		if line.is_empty():
			continue
		# coupe que pour un seul separateur par ligne (,)
		var parts = line.split(",", true, 1)
		if parts.size() == 2:
			dict[parts[0].strip_edges()] = parts[1].strip_edges()
	return dict
