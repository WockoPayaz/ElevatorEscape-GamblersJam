extends Control


@onready var menu_content = $menuContent
@onready var instructions_content = $instructionsContent

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	instructions_content.hide()
	$menuContent/PlayButton.pressed.connect(play_game)
	$menuContent/instructions.pressed.connect(show_instructions)
	$instructionsContent/back.pressed.connect(show_menu)
	
func play_game() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	
func show_instructions() -> void:
	menu_content.hide()
	instructions_content.show()
	
func show_menu() -> void:
	instructions_content.hide()
	menu_content.show()
