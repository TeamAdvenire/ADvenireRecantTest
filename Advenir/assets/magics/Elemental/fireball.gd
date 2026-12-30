extends ElementalMagic
class_name Fireball

var fireballScene := preload("res://assets/magics/Elemental/FireballScene.tscn")


var directionToStore: Vector2 = Vector2.ZERO

func _init() -> void:
	self.title = "Fireball"
	self.description = "makes a fireball to destroy your enemies!!!"
	self.typeOfElement = element_type.FIRE
	self.mp = 30;

func use(direction: Vector2 = Vector2.ZERO):
	afterDirection(direction)

	#cast fireball
	print("fireball!! ")

func afterDirection(direction: Vector2):
	if !SignalBus.checkUseMana(mp):
		SignalBus.pause.emit(false)
		return
	await SignalBus.waitForTime(0.1)
	SignalBus.pause.emit(false)
	self.directionToStore = direction
	SignalBus.spawnSceneOnPlayer.emit(fireballScene, fireballSpawned)

	
func fireballSpawned(fireball: Node2D):
	fireball = fireball as FireballScene
	print("fireball spawned!!")
	print(directionToStore)
	fireball.startMovement(directionToStore.normalized() * 200)
	


func is_hovering():
	pass
	
