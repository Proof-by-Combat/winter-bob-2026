extends Node2D

@onready var dialog_text = $DialogText
@onready var selection_box = $SelectionBox
@onready var selection_text = $SelectionText
@onready var history_text = $HistoryText
@onready var dialog_toggle = $DialogToggle


var initial_selection_text = "[url=move]MOVE[/url]\n[url=attack]ATTACK[/url]\n[url=block]BLOCK[/url]"
#var initial_selection_text = "[url=attack]ATTACK[/url]\n[url=block]BLOCK[/url]"
var movement_selection_text = "[url=up]UP[/url]\n[url=right]RIGHT[/url]\n[url=down]DOWN[/url]\n[url=left]LEFT[/url]\n[url=back]BACK[/url]"
var attack_selection_text = "[url=fireball]FIREBALL[/url]\n[url=lightning]LIGHTNING[/url]\n[url=smite]SMITE[/url]\n[url=back]BACK[/url]\n"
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

func _on_meta_clicked(meta):
	match meta:
		"move":
			update_selection_text(movement_selection_text)
		"attack":
			update_selection_text(attack_selection_text)
		"block":
			update_selection_text(initial_selection_text)
			update_dialog("Player blocked!")
		"up":
			update_selection_text(initial_selection_text)
			update_dialog("Player moved up!")
		"down":
			update_selection_text(initial_selection_text)
			update_dialog("Player moved down!")
		"left":
			update_selection_text(initial_selection_text)
			update_dialog("Player moved left!")
		"right":
			update_selection_text(initial_selection_text)
			update_dialog("Player moved right!")
		"fireball":
			update_selection_text(initial_selection_text)
			update_dialog("Player casted Fireball!")
		"lightning":
			update_selection_text(initial_selection_text)
			update_dialog("Player casted Lightning!")
		"smite":
			update_selection_text(initial_selection_text)
			update_dialog("Player casted Smite!")
		"back":
			update_selection_text(initial_selection_text)
		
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
		
		
	
