extends Node2D
@onready var level=$"../"
var speed=1100



func _process(delta):
	position.x-=speed*delta
	if position.x<-1700:
		level.spawnModules(position.x+(level.amnt*level.offset))
		queue_free()
