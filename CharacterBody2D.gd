extends CharacterBody2D

const RUN_SPEED = 200
const JUMP_FORCE = -450
const GRAVITY = 1200
const LANE_POSITIONS = [100, 200, 300]  # من فوق لتحت
var current_lane := 1

@onready var animated_sprite := $AnimatedSprite2D

func _ready():
	global_position.y = LANE_POSITIONS[current_lane]

func _physics_process(delta):
	var velocity = Vector2.ZERO

	# الجري التلقائي
	velocity.x = RUN_SPEED

	# الجاذبية
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# القفز
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE
		animated_sprite.play("jump")

	# الانتقال بين المسارات
	if Input.is_action_just_pressed("ui_up") and current_lane > 0:
		current_lane -= 1
		animated_sprite.play("up")
	elif Input.is_action_just_pressed("ui_down") and current_lane < LANE_POSITIONS.size() - 1:
		current_lane += 1
		animated_sprite.play("down")

	# تحريك اللاعب للمسار المطلوب
	var target_y = LANE_POSITIONS[current_lane]
	global_position.y = lerp(global_position.y, target_y, 10 * delta)

	# أنيميشن الجري
	if is_on_floor() and not Input.is_action_just_pressed("jump") and not Input.is_action_just_pressed("ui_up") and not Input.is_action_just_pressed("ui_down"):
		animated_sprite.play("run")

	# تنفيذ الحركة
	self.velocity = velocity
	move_and_slide()
