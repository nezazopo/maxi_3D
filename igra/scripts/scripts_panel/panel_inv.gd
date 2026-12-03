extends Panel

@onready var panel_opis_rastline: Panel = $"../PanelOpisRastline"
@onready var label_pritisni: Label = $"../LabelPritisni"
const GRID_CONTAINER_INV = preload("uid://d1rulweltkent")

var vseCelice: Array[Panel] = []
var stran: GridContainer
var strani: Array[GridContainer]
var i = 0
var trenutnaStran: GridContainer

var izhodiscni_polozaj: Vector2
var bounce_tween: Tween

func _ready() -> void:
	self.visible = false
	izhodiscni_polozaj = position
	stran = GRID_CONTAINER_INV.instantiate()
	trenutnaStran = stran
	strani.append(stran)
	self.add_child(stran)
	prikazi_stran()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("I_pressed"):
		toggle()
	if self.visible and Input.is_action_just_pressed("ListNaprej"):
		listajNaprej()
	if self.visible and Input.is_action_just_pressed("ListNazaj"):
		listajNazaj()

func _on_button_inv_pressed() -> void:
	toggle()

func _on_button_zapri_inv_pressed() -> void:
	toggle()

func toggle():
	if self.visible == false:
		panel_opis_rastline.visible = false
		if label_pritisni.visible:
			label_pritisni.visible = false
		trenutnaStran = strani[0]
		prikazi_stran()
		self.visible = true
		zacni_poskakovanje()
	else:
		ustavi_poskakovanje()
		self.visible = false
		i = 0

func dodaj_celico(celica: Panel):
	if stran.get_child_count() == 6:
		stran = GRID_CONTAINER_INV.instantiate()
		strani.append(stran)
		self.add_child(stran)
		prikazi_stran()
	stran.add_child(celica)

func _on_button_inv_desno_pressed() -> void:
	listajNaprej()

func _on_button_inv_levo_pressed() -> void:
	listajNazaj()

func listajNaprej():
	if i < strani.size() - 1:
		i += 1
	else:
		i = 0
	trenutnaStran = strani[i]
	prikazi_stran()

func listajNazaj():
	if i > 0:
		i -= 1
	else:
		i = strani.size() - 1
	trenutnaStran = strani[i]
	prikazi_stran()

func prikazi_stran():
	for s in strani:
		s.visible = false
	trenutnaStran.visible = true

func zacni_poskakovanje() -> void:
	ustavi_poskakovanje()
	# kratek skok ob odprtju
	position = izhodiscni_polozaj + Vector2(0, 24)
	bounce_tween = create_tween()
	bounce_tween.set_trans(Tween.TRANS_BOUNCE)
	bounce_tween.set_ease(Tween.EASE_OUT)
	bounce_tween.tween_property(self, "position", izhodiscni_polozaj, 0.45)
	bounce_tween.tween_callback(zanka_poskakovanja)

func zanka_poskakovanja() -> void:
	if not visible:
		return
	bounce_tween = create_tween()
	bounce_tween.set_loops()
	bounce_tween.set_trans(Tween.TRANS_SINE)
	bounce_tween.set_ease(Tween.EASE_IN_OUT)
	bounce_tween.tween_property(self, "position:y", izhodiscni_polozaj.y - 10, 0.35)
	bounce_tween.tween_property(self, "position:y", izhodiscni_polozaj.y + 8, 0.35)

func ustavi_poskakovanje() -> void:
	if bounce_tween and bounce_tween.is_valid():
		bounce_tween.kill()
	bounce_tween = null
	position = izhodiscni_polozaj
