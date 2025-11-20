extends Control

func _ready() -> void:
	Multiplayer.new_player.connect(_on_new_player)

func _on_new_player(id: int) -> void:
	var label := Label.new()
	label.text = str(id)
	%PlayerList.add_child(label)

func _on_host_button_pressed() -> void:
	%Buttons.hide()
	Multiplayer.start_server()
	%StartGame.show()

func _on_join_button_pressed() -> void:
	%Buttons.hide()
	Multiplayer.join_server()

func _on_start_game_pressed() -> void:
	Multiplayer.start_game.rpc()
