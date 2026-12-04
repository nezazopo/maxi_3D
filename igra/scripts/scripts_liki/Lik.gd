extends Node3D
class_name Lik

@export var ime: String
@export var koImaš: String
@export var koNimaš: String
 
var isPlayerInside = null

@onready var game_manager: Node = $"../GameManager"
@onready var panel_izberi_dn: Panel = $"../ControlPanel/PanelIzberiDN"
@onready var panel_e: Panel = $"../ControlPanel/PanelE"
@onready var panel_rez: Panel = $"../ControlPanel/PanelRez"
@onready var label_rez: Label = $"../ControlPanel/PanelRez/LabelRez"
@onready var timer_rez: Timer = $"../ControlPanel/PanelRez/TimerRez"


var inv_celica = null

const InvCelica = preload("uid://c7toowx5upyjc")

func _ready():
	add_to_group("rastline")
	var nova_celica = InvCelica.instantiate()
	nova_celica.ime = ime
	self.inv_celica = nova_celica	
	var inv = get_parent().get_node("ControlPanel/PanelInv")
	inv.call_deferred("dodaj_celico", nova_celica)
	
	panel_e.visible = false
	panel_rez.visible = false

	#pripravim panel za izbiro
	if(panel_izberi_dn != null):
		panel_izberi_dn.visible = false;
		
	add_to_group("rastline") #rastlino dodam v "rastline", array, definiran v gamemanager
	$Area3D.body_entered.connect(_on_body_entered)
	$Area3D.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D):
	if body is CharacterBody3D:  #ce je igralec vstopil v okolico rastline
		## video
		isPlayerInside = true
		panel_e.visible = true
		game_manager.trenutnaRastlina = self
		
func _on_body_exited(body: Node3D):
	if body is CharacterBody3D:
		isPlayerInside = false
		panel_e.visible = false
		game_manager.trenutnaRastlina = null;
			
func prikazi_dn():
	panel_e.visible = false

	panel_izberi_dn.visible = true;	#panel da/ne
		
	var odgovor = await panel_izberi_dn.odgovor_izbran
		
	panel_izberi_dn.visible = false

	

	
	
		
	panel_rez.visible = true
	timer_rez.start()
	await timer_rez.timeout
	panel_rez.visible = false
