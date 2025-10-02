extends Node2D

var platform_scene = preload("res://node_2d.tscn") # عدلي المسار
@export var initial_count := 5
@export var platform_spacing := 300.0
@export var gap_size := 150.0
@onready var player :=$"."

var lanes := [-200.0, -500.0, -800.0]
var last_platform_x := -platform_spacing - gap_size # علشان أول منصة تبدأ عند X=0

func _ready():
	# خلي اللاعب يبدأ على أول Lane
	player.global_position = Vector2(0, lanes[0] - 50) # 50 = margin فوق المنصة

	for i in range(initial_count):
		spawn_platform_group()

func _process(_delta):
	if player.global_position.x + 600 > last_platform_x:
		spawn_platform_group()

func spawn_platform_group():
	var x_pos = last_platform_x + platform_spacing + gap_size

	for lane_y in lanes:
		var platform = platform_scene.instantiate()
		get_parent().call_deferred("add_child", platform)
		platform.global_position = Vector2(x_pos, lane_y)

	last_platform_x = x_pos
