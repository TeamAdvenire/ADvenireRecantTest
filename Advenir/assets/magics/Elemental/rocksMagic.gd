extends ElementalMagic
class_name RocksMagic

func _init() -> void:
	self.title = "Rocks"
	self.description = "omg rocks"
	self.typeOfElement = element_type.METAL
	self.mp = 15;

func use(direction: Vector2 = Vector2.ZERO):
	print("using magic because it works fine :)")
	
	SignalBus.pause.emit(false)

	

func is_hovering():
	pass
