extends Node

var tocke = 3
var liki: Array[Lik] = []
var trenutniLik = null
var konec = false

@onready var timer: Timer = $"../Timer"
@onready var panel_konec: Panel = $"../ControlPanel/PanelKonec"
@onready var panel_opis_rastline: Panel = $"../ControlPanel/PanelOpisRastline"
@onready var panel_e: Panel = $"../ControlPanel/PanelE"
@onready var label_pritisni: Label = $"../ControlPanel/LabelPritisni"
@onready var panel_kviz: Panel = $"../ControlPanel/PanelKviz"
@onready var texture_rect_esc: TextureRect = $"../ControlPanel/TextureRectESC"
@onready var zmaga: AudioStreamPlayer = $"../Avdio/Zmaga"
@onready var poraz: AudioStreamPlayer = $"../Avdio/Poraz"
@onready var ambient: AudioStreamPlayer = $"../Avdio/Ambient"

func _ready():
	if get_tree().paused:
		get_tree().paused = false
		ambient.play()
	var liki_nodes = get_tree().get_nodes_in_group("liki")
	liki.assign(liki_nodes)
	
func _process(delta: float) -> void:
	pass
