extends RigidBody2D
class_name FireballScene

@export var damageAmmount := 10
@export var multiplier := Vector2(-1, -1)


@export var damageAllowed := 30

@export var timeToMove := 20

var timer: Timer

func _ready() -> void:
	position.y -= 10
	if !SignalBus.is_connected("pause", onPause):
		SignalBus.pause.connect(onPause) 
var previousVelocity := Vector2.ZERO

func startMovement(direction: Vector2):
	previousVelocity = direction * multiplier
	set_axis_velocity(direction * multiplier)
	startTimer()

func startTimer() -> void:
	timer = Timer.new()
	timer.wait_time = timeToMove 
	
	add_child(timer)
	
	timer.timeout.connect(onTimer);
	timer.start()

func onTimer():
	queue_free()


func onPause(value: bool) -> void:
	if value: 
		timer.paused = true
		linear_velocity = Vector2.ZERO
	else:
		set_axis_velocity(previousVelocity) #TODO: Gives back too much velocity again
		timer.paused = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.has_method("doDamage")):
		damageAllowed -= area.doDamage(damageAmmount)
		if(damageAllowed <= 0):
			queue_free()
			
