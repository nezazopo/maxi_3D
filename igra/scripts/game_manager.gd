extends Node

var tocke = 3
var liki: Array[Lik] = []
var indeksLika = 0

var stvari: Array[Stvar] = []
var konec = false


@onready var panel_konec: Panel = $"../ControlPanel/PanelKonec"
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
