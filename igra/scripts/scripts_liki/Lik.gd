extends Node3D
class_name Lik

@export var ime: String
@export var koImaš: String
#katera vrsta spremenljivke je to?:
#@export var koNimaš: ?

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
		
		if self.ime == "Krtača":
			for s in game_manager.stvari:
				if s.ime == "Krtača":
					# dopolni (ena vrstica)
					print("dobil si krtačo")
		
		if self.ime == "muca":
			for s in game_manager.stvari:
				# kaj iščemo?:
				#if s.ime == 
					if s.prisotnost == true:
						print(self.koImaš)
						for s2 in game_manager.stvari:
							if s2.ime == "Muha":
								if s2.prisotnost == true:
									print(self.koImaš)
					else:
						print(self.koNimaš)

func _on_body_exited(body: Node3D):
	if body is CharacterBody3D:
		isPlayerInside = false
		game_manager.trenutniLik = null
