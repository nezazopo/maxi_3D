extends Node3D
class_name Lik

@export var ime: String
@export var koImaš: String
@export var koNimaš: String

var isPlayerInside = false

@onready var game_manager: Node = $"../GameManager"

func _ready():
	add_to_group("liki")
	
	$Area3D.body_entered.connect(_on_body_entered)
	$Area3D.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D):
	if body is CharacterBody3D:
		game_manager.trenutniLik = self
		isPlayerInside = true
		
		var indeks = game_manager.liki.find(self)
		
		# Varnostni check
		if indeks == -1 or indeks >= game_manager.stvari.size():
			print("Napaka: indeks ni veljaven! indeks =", indeks)
			return
		
		# Posebej za Krtačo – takoj jo dobiš
		if self.ime == "Krtača":
			game_manager.stvari[indeks].prisotnost = true
		
		# Preveri, ali stvar imaš
		if game_manager.stvari[indeks].prisotnost == true:
			print(self.koImaš)
		else:
			print(self.koNimaš)

func _on_body_exited(body: Node3D):
	if body is CharacterBody3D:
		isPlayerInside = false
		game_manager.trenutniLik = null

func prikazi_govor():
	if game_manager.trenutniLik:
		print(game_manager.trenutniLik.ime)
