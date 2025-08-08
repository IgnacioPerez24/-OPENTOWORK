extends CanvasLayer
class_name Registro

var Tapa_reg : bool = true
var NPC_reg : bool = false
var PC_reg : bool = false
var Rec1_reg : bool = false
var Rec2_reg : bool = false
var Rec3_reg : bool = false
var Dead_reg : bool = false
var Mom_reg : bool = false

@onready var _tapa_reg: TextureRect = $Panel/PanelContainer/Tapa
@onready var _npc_reg: TextureRect = $"Panel/PanelContainer/NPC Reg"
@onready var _pc_reg: TextureRect = $"Panel/PanelContainer/PC Reg"
@onready var _rectruiter_1_reg: TextureRect = $"Panel/PanelContainer/Rectruiter 1 Reg"
@onready var _recruiter_2_reg: TextureRect = $"Panel/PanelContainer/Recruiter 2 Reg"
@onready var _recruiter_3_reg: TextureRect = $"Panel/PanelContainer/Recruiter 3 Reg"
@onready var _dead_reg: TextureRect = $"Panel/PanelContainer/Dead Reg"
@onready var _mom_reg: TextureRect = $"Panel/PanelContainer/Mom Reg"

var pages: Array = []      
var current_page: int = 0  

signal Reg_Closed

func _ready() -> void:
	GAME_MANAGER.Reg = self

func Start():
	_load_pages()
	show()
	layer = 2

func End():
	layer = 0
	hide()
	Reg_Closed.emit()

func _load_pages():
	
	pages.clear()

	if Tapa_reg: pages.append(_tapa_reg)
	if NPC_reg: pages.append(_npc_reg)
	if PC_reg: pages.append(_pc_reg)
	if Rec1_reg: pages.append(_rectruiter_1_reg)
	if Rec2_reg: pages.append(_recruiter_2_reg)
	if Rec3_reg: pages.append(_recruiter_3_reg)
	if Dead_reg: pages.append(_dead_reg)
	if Mom_reg: pages.append(_mom_reg)

	for page in pages:
		page.hide()
	if pages.size() > 0:
		current_page = 0
		pages[current_page].show()

func _on_previous_pressed() -> void:
	if pages.size() == 0: return
	pages[current_page].hide()
	current_page = (current_page - 1 + pages.size()) % pages.size()
	pages[current_page].show()

func _on_next_pressed() -> void:
	if pages.size() == 0: return
	pages[current_page].hide()
	current_page = (current_page + 1) % pages.size()
	pages[current_page].show()
