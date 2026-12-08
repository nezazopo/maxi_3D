extends Node
class_name Stvar

@export var ime: String
@export var slike: Texture2D
@export var prisotnost: bool = false

var inv_celica = null
const InvCelica = preload("uid://c7toowx5upyjc")

func setup_inventory_cell():
	var nova_celica = InvCelica.instantiate()
	nova_celica.ime = ime
	# Če imaš teksturo:
	# nova_celica.ikona = slike
	self.inv_celica = nova_celica
	
	var inv = get_tree().get_first_node_in_group("inventory_panel") # ali pot
	# Začasno uporabi to, kar že imaš:
	var inv_panel = get_parent().get_node_or_null("ControlPanel/PanelInv")
	if inv_panel:
		inv_panel.call_deferred("dodaj_celico", nova_celica)
