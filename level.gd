extends Node2D

@export var platform_group_scene: PackedScene
@export var module_width: float = 700.0 # عدّليها حسب حجم الوحدة
@export var module_count: int = 4 # كام وحدة منصات نكرّرهم
@export var player_path: NodePath # اللاعب

var modules: Array[Node2D] = []
var player: Node2D

func _ready():
	player = get_node("res://player.tscn")

	for i in range(module_count):
		var module = platform_group_scene.instantiate()
		module.position.x = i * module_width
		add_child(module)
		modules.append(module)

func _process(_delta):
	for module in modules:
		if player.position.x - module.position.x > module_width * 1.5:
			module.position.x += module_width * module_count
