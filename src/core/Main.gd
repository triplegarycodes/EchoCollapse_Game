extends Node

const LEVEL_PATH: String = "res://scenes/levels/Level01.tscn"
const PLAYER_SCENE := preload("res://scenes/player/Player.tscn")
const HUD_SCENE := preload("res://scenes/hud/HUD.tscn")

var player: Node3D
var hud: CanvasLayer

func _ready() -> void:
	Game.level_loaded.connect(_on_level_loaded)
	SceneLoader.change_scene_to_file(LEVEL_PATH)
	_spawn_hud()

func _spawn_hud() -> void:
	if hud:
		return
	hud = HUD_SCENE.instantiate()
	get_tree().root.add_child(hud)

func _on_level_loaded(_scene_path: String) -> void:
	_spawn_player()

func _spawn_player() -> void:
	if player and is_instance_valid(player):
		player.queue_free()
	var level := SceneLoader.current_scene
	var spawn: Node3D = null
	if level:
		spawn = level.get_node_or_null("PlayerSpawn")
	player = PLAYER_SCENE.instantiate()
	get_tree().root.add_child(player)
	if spawn:
		player.global_transform = spawn.global_transform
