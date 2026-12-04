extends Node

var tocke = 3
var liki: Array[Lik] = []
var trenutniLik
var indeksLika = 0
var konec = false

@onready var panel_tocke: Panel = $"../ControlPanel/PanelTocke"
@onready var timer: Timer = $"../Timer"
@onready var panel_konec: Panel = $"../ControlPanel/PanelKonec"
@onready var panel_opis_rastline: Panel = $"../ControlPanel/PanelOpisRastline"
@onready var panel_e: Panel = $"../ControlPanel/PanelE"
@onready var label_pritisni: Label = $"../ControlPanel/LabelPritisni"
@onready var panel_kviz: Panel = $"../ControlPanel/PanelKviz"
@onready var texture_rect_esc: TextureRect = $"../ControlPanel/TextureRectESC"
@onready var panel_poisci_rastlino: Panel = $"../ControlPanel/PanelPoisciRastlino"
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
	if(Input.is_action_just_pressed("E") and trenutniLik != null and !panel_kviz.visible):
		panel_e.visible = false
		label_pritisni.visible = false
		trenutniLik.prikazi_dn()
