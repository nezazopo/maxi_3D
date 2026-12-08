extends Node
class_name Stvar

@export var ime: String
@export var slike: Array[Texture2D]
@export var prisotnost: bool
 
var isPlayerInside = null
@onready var aspect_ratio_container: AspectRatioContainer = $"../ControlPanel/PanelIzberiDN/AspectRatioContainer"
@onready var game_manager: Node = $"../GameManager"
@onready var timer_rez: Timer = $"../ControlPanel/PanelRez/TimerRez"
@onready var video_stream_playerE: VideoStreamPlayer = $"../ControlPanel/PanelE/AspectRatioContainer/VideoStreamPlayer"
@onready var narobe: AudioStreamPlayer = $"../Avdio/Narobe"
@onready var pravilno: AudioStreamPlayer = $"../Avdio/Pravilno"

var inv_celica = null

const InvCelica = preload("uid://c7toowx5upyjc")

func _ready():
	add_to_group("stvari") #Kaj sem naredila tukaj?
	
	#Pripravim stvari za inventorij (ni treba, da razumeš):
	var nova_celica = InvCelica.instantiate()
	nova_celica.ime = ime
	self.inv_celica = nova_celica	
	var inv = get_parent().get_node("ControlPanel/PanelInv")
	inv.call_deferred("dodaj_celico", nova_celica)
