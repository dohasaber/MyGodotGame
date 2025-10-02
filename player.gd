extends CharacterBody2D

const GRAVITY = 1700
const JUMP_FORCE = -650

# مواقع الـ lanes
var lanes := [-200.0, -600.0, -1000.0]
var current_lane := 0  

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var coin_count = 0

func add_coin():
	coin_count += 1
	
	# تحديث الـ Label على الشاشة
	var label = get_tree().get_root().get_node("main_game/CanvasLayer/coinlabel")
	label.text = "Coins: %d" % coin_count

func _ready():
	# ضبط موضع اللاعب عند البداية على أول lane
	global_position.y = lanes[current_lane]

# تحديث lane بناءً على الموضع الحالي
func _update_lane_from_position():
	var closest_lane = 0
	var min_distance = abs(global_position.y - lanes[0])
	for i in range(1, lanes.size()):
		var dist = abs(global_position.y - lanes[i])
		if dist < min_distance:
			min_distance = dist
			closest_lane = i
	current_lane = closest_lane

func _physics_process(_delta):
	# اللاعب مش بيتحرك يمين/شمال
	self.velocity.x = 0  
	anim.play("run")

	# الجاذبية
	self.velocity.y += GRAVITY * _delta

	# قفز
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		self.velocity.y = JUMP_FORCE
		anim.play("jump")

	# lane لأعلى
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		if current_lane < lanes.size() - 1:
			current_lane += 1
			global_position.y = lanes[current_lane]
			self.velocity.y = -100
			anim.play("up")

	# lane لأسفل
	if Input.is_action_just_pressed("ui_down") and is_on_floor():
		if current_lane > 0:
			current_lane -= 1
			global_position.y = lanes[current_lane]
			self.velocity.y = 100
			anim.play("down")

	if position.y > 900:
		get_tree().change_scene_to_file("res://gameover.tscn")

	move_and_slide()
	global_position.x = 2770 


	# تحديث lane حسب الموضع الحالي لكن فقط لو على الأرض
	if is_on_floor():
		_update_lane_from_position()

	# رجوع تلقائي لوضع الجري بعد أي حركة
	if is_on_floor() and anim.animation != "run":
		anim.play("run")
