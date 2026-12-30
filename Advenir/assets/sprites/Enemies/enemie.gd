extends Area2D

signal enemieHurt(ammount)
signal enemieDefeated

@export var attackAmmount: float = 3
@export var attackFrequency: float = 1

@export var enemieHealth: float = 3

func _ready() -> void:
	health = enemieHealth
	if !SignalBus.is_connected("pause", pause):
		SignalBus.pause.connect(pause)

var health: float:
	set(value): 
		if(value <= 0):
			defeated()
		health = value



func doDamage(value) -> int:
	if !isBeingDefeated:
		enemieHurt.emit(value)
		health -= value
		if(health < 0):
			return value - health
	return value
	
var isBeingDefeated = false

func defeated():
	if !isBeingDefeated:
		enemieDefeated.emit()
		isBeingDefeated = true

var beAttacked: Node2D

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("damage") && attackAmmount > 0:
		body.damage(attackAmmount)
		beAttacked = body
		createTimer()
		beAttacked = body

func _on_body_exited(body: Node2D) -> void:
	if body.has_method("damage") && attackAmmount > 0:
		timer.stop()

var timer: Timer
func createTimer():
	timer = Timer.new()
	add_child(timer)
	timer.wait_time = attackFrequency
	timer.connect("timeout", onTimerTimeOut)
	timer.start()
	
func onTimerTimeOut():
	if !isPaused:
		beAttacked.damage(attackAmmount)
	
var isPaused := false

func pause(trueFalse: bool) -> void:
	isPaused = trueFalse
	
