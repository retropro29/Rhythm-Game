extends CanvasLayer

var current_song = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for songs in  $Control/ScrollContainer/VBoxContainer.get_children():
		songs.change_level_select.connect(_change_level_select)

func _change_level_select(body):
	if current_song != null:
		current_song.set_selected(false)

	current_song = body
	current_song.set_selected(true)
