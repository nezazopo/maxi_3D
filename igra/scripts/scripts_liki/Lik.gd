extends Node3D
class_name Lik

@export var ime: String
@export var koImaš: String
@export var koNimaš: String

var isPlayerInside = null

@onready var game_manager: Node = $"../GameManager"

func _ready():
	add_to_group("liki")
	
	$Area3D.body_entered.connect(_on_body_entered)
	$Area3D.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D):
	#če igralec vstopi v prostor lika...
	if body is CharacterBody3D:  #ce je igralec vstopil v okolico rastline
		isPlayerInside = true
		
		#se sproži govor
		if(game_manager.stvari[game_manager.indeksLika].prisotno):
			print(koImaš)
		else:
			print(koNimaš)
		
func _on_body_exited(body: Node3D):
	if body is CharacterBody3D:
		isPlayerInside = false
		game_manager.trenutnaRastlina = null;
	
