extends Button


signal change_level_select(body)

@export var difficulty: int
@export var image: Texture2D
@export var song_name: String
@export var artist_name: String
@export var bpm: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TextureContainer/TextureRect.texture = image
	$Name.text = song_name
	$Artist.text = artist_name
	$BPM.text = str(bpm)

func set_selected(selected: bool):
	var style = get_theme_stylebox("normal").duplicate() as StyleBoxFlat
	
	if selected:
		style.set_border_width_all(3)
		style.border_color = Color.AQUA
	else:
		style.set_border_width_all(0)
		
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)


func _on_pressed() -> void:
	emit_signal("change_level_select", self)
