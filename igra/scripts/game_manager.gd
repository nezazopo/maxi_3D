extends Node

var liki: Array[Lik] = []
var stvari: Array[Stvar] = []

var trenutniLik = null
var konec = false

@onready var timer: Timer = $"../Timer"
@onready var panel_konec: Panel = $"../ControlPanel/PanelKonec"
@onready var label_pritisni: Label = $"../ControlPanel/LabelPritisni"
@onready var texture_rect_esc: TextureRect = $"../ControlPanel/TextureRectESC"
@onready var zmaga: AudioStreamPlayer = $"../Avdio/Zmaga"
@onready var poraz: AudioStreamPlayer = $"../Avdio/Poraz"
@onready var ambient: AudioStreamPlayer = $"../Avdio/Ambient"

func _ready():
	if get_tree().paused:
		get_tree().paused = false
		ambient.play()
	
	# 1. Zberi like
	var liki_nodes = get_tree().get_nodes_in_group("liki")
	liki.assign(liki_nodes)
	print("Število likov: ", liki.size())
	
	# 2. Ustvari stvari (inventory items)
	ustvari_stvari()

func ustvari_stvari():
	#--- krtača ---
	var krtaca = Stvar.new()
	krtaca.ime = "Krtača"
	krtaca.slike = preload("res://assets/ikone/backpack.png")
	krtaca.prisotnost = false
	
	add_child(krtaca)
	stvari.append(krtaca)
	krtaca.setup_inventory_cell()
	
	#muha
	var muha = Stvar.new()
	muha.ime = "Muha"
	# muha.slike = preload("res://assets/ikone/muha.png")
	muha.prisotnost = false
	add_child(muha)
	stvari.append(muha)
	muha.setup_inventory_cell()
	
	print("Število stvari: ", stvari.size())
