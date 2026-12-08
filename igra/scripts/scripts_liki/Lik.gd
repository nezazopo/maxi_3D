extends Node3D
class_name Lik

#Kako se tem stvarem reče?:
@export var ime: String
@export var koImaš: String
@export var koNimaš: String
 
#Spremenljivka, ki jo bomo preverjali:
var isPlayerInside = null

#Glavna skripta za delovanje video igre:
@onready var game_manager: Node = $"../GameManager"

var inv_celica = null

const InvCelica = preload("uid://c7toowx5upyjc")

func _ready():
	add_to_group("liki") #lik dodam v "liki" (array, definiran v gamemanager)=
	
	#Za preverjanje, če smo vstopili v prostor lika:
	$Area3D.body_entered.connect(_on_body_entered)
	$Area3D.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D):
	if body is CharacterBody3D:  #Ce je igralec vstopil v okolico lika A,
		#spremenljivka trenutniLik postane ta lik A:
		game_manager.trenutniLik = self
		
func _on_body_exited(body: Node3D):
	if body is CharacterBody3D:
		isPlayerInside = false
		#Ni več trenutnegaLika:
		game_manager.trenutnaRastlina = null;
			
func prikazi_govor():
	print(game_manager.trenutniLik.govor)
	pass
