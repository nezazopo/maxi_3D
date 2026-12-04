extends Node
class_name Stvar

@export var ime: String
@export var slike: Array[Texture2D]
@export var prisotnost: bool
 
var isPlayerInside = null
@onready var aspect_ratio_container: AspectRatioContainer = $"../ControlPanel/PanelIzberiDN/AspectRatioContainer"
@onready var game_manager: Node = $"../GameManager"
@onready var panel_izberi_dn: Panel = $"../ControlPanel/PanelIzberiDN"
@onready var video_stream_player: VideoStreamPlayer = $"../ControlPanel/PanelIzberiDN/AspectRatioContainer/VideoStreamPlayer"
@onready var panel_e: Panel = $"../ControlPanel/PanelE"
@onready var panel_rez: Panel = $"../ControlPanel/PanelRez"
@onready var label_rez: Label = $"../ControlPanel/PanelRez/LabelRez"
@onready var timer_rez: Timer = $"../ControlPanel/PanelRez/TimerRez"
@onready var video_stream_playerE: VideoStreamPlayer = $"../ControlPanel/PanelE/AspectRatioContainer/VideoStreamPlayer"
@onready var panel_kviz: Panel = $"../ControlPanel/PanelKviz"
@onready var narobe: AudioStreamPlayer = $"../Avdio/Narobe"
@onready var pravilno: AudioStreamPlayer = $"../Avdio/Pravilno"

var inv_celica = null

const InvCelica = preload("uid://c7toowx5upyjc")

func _ready():
	add_to_group("stvari")
	var nova_celica = InvCelica.instantiate()
	nova_celica.ime = ime
	self.inv_celica = nova_celica	
	var inv = get_parent().get_node("ControlPanel/PanelInv")
	inv.call_deferred("dodaj_celico", nova_celica)
	
	panel_e.visible = false
	panel_rez.visible = false
	#pripravim video
	if(aspect_ratio_container != null):
		aspect_ratio_container.visible = false
	#pripravim panel za izbiro
	if(panel_izberi_dn != null):
		panel_izberi_dn.visible = false;
		
	add_to_group("stvari") #rastlino dodam v "rastline", array, definiran v gamemanager

			
func prikazi_dn():
	panel_e.visible = false
	video_stream_player.stream = self.video
	video_stream_player.play()
	aspect_ratio_container.visible = true #video
	panel_izberi_dn.visible = true;	#panel da/ne
		
	var odgovor = await panel_izberi_dn.odgovor_izbran
		
	panel_izberi_dn.visible = false
	aspect_ratio_container.visible = false
	

	
	
		
	panel_rez.visible = true
	timer_rez.start()
	await timer_rez.timeout
	panel_rez.visible = false
