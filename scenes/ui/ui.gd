extends Node2D
class_name UI

@onready var dialog_text = $DialogText
@onready var selection_box = $SelectionBox
@onready var selection_text = $SelectionText
@onready var history_text = $HistoryText
@onready var dialog_toggle = $DialogToggle

## Used for communicating the click action being done in Player
## 
## Possible values: 
##	WAITING - not currently looking for input
##	MOVE - awaiting a valid move 
##	FIREBALL - awaiting a valid fireball target
##	LIGHTNING - awaiting a valid lightning target
##	SMITE - awaiting a valid smite target
enum Action {
	WAITING,
	MOVE,
	FIREBALL,
	LIGHTNING,
	SMITE
}

var awaiting: Action = Action.WAITING


var initial_selection_text = "[url=move]MOVE[/url]\n[url=attack]ATTACK[/url]\n[url=block]BLOCK[/url]"
var movement_selection_text = "[url=up]UP[/url]\n[url=right]RIGHT[/url]\n[url=down]DOWN[/url]\n[url=left]LEFT[/url]\n[url=back]BACK[/url]"
var attack_selection_text = "[url=fireball]FIREBALL[/url]\n[url=lightning]LIGHTNING[/url]\n[url=smite]SMITE[/url]\n[url=back]BACK[/url]\n"
var back_attack_selection_text = "[url=attack]BACK[/url]"
var back_selection_text = "[url=back]BACK[/url]"
var waiting_selection_text = ""

var selection_border = 5 #size between edge of selection text and selection box

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	history_text.visible = false
	dialog_text.text = "Hello! [b] Bold [/b] \n [color=green] green [/color]"
	update_selection_text(initial_selection_text)
	dialog_toggle.connect("button_down", _toggle_dialog)
	selection_text.connect("meta_clicked", _on_meta_clicked)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func update_dialog(string: String) -> void:
	dialog_text.text = string
	history_text.append_text("\n" + string)
	
func update_selection_text(string : String) -> void:
	selection_text.text = string
	var _rec = selection_text.get_content_height()
	var _y = selection_box.polygon[0].y - _rec  - selection_border
	selection_box.polygon[1].y = _y
	selection_box.polygon[2].y = _y

func start_selection() -> void:
	update_selection_text(initial_selection_text)
	
func start_wait() -> void:
	update_selection_text("")
	awaiting = Action.WAITING

func _on_meta_clicked(meta):
	match meta:
		"back":
			awaiting = Action.WAITING
			update_selection_text(initial_selection_text)
		"move":
			awaiting = Action.MOVE
			update_selection_text(back_selection_text)
		"attack":
			awaiting = Action.MOVE
			update_selection_text(attack_selection_text)
		"block":
			awaiting = Action.MOVE
			update_selection_text(initial_selection_text)
			update_dialog("Player blocked!")
		"fireball":
			awaiting = Action.FIREBALL
			update_selection_text(back_attack_selection_text)
			update_dialog("Player casted Fireball!")
		"lightning":
			awaiting = Action.LIGHTNING
			update_selection_text(back_attack_selection_text)
			update_dialog("Player casted Lightning!")
		"smite":
			awaiting = Action.SMITE
			update_selection_text(back_attack_selection_text)
			update_dialog("Player casted Smite!")
		
		_:
			update_selection_text("BWOOP\nBWOOP")
	#selection_text.append_text(meta)

func _toggle_dialog():
	if (dialog_toggle.text == "History"):
		dialog_toggle.text = "Current"
		dialog_text.visible = false
		history_text.visible = true
	
	elif dialog_toggle.text == "Current":
		dialog_toggle.text = "History"	
		dialog_text.visible = true
		history_text.visible = false
		
		
	
