extends Magic
class_name ElementalMagic


static var terra = preload("res://assets/magics/Terra.tres")
static var frost = preload("res://assets/magics/Frost.tres")
static var fire = preload("res://assets/magics/Fire.tres")
static var water = preload("res://assets/magics/Water.tres")
static var nature = preload("res://assets/magics/Nature.tres")
static var electricity = preload("res://assets/magics/Electricity.tres")
static var spirit = preload("res://assets/magics/Spirit.tres")
static var metal = preload("res://assets/magics/Metal.tres")
static var wind = preload("res://assets/magics/Wind.tres")




enum element_type {TERRA, FROST, FIRE, WATER, NATURE, ELECTRICITY, SPIRIT, METAL, WIND}

var typeOfElement: element_type

func _init(title, desc, elementtype, mp) -> void:
	self.title = title
	self.description = desc
	self.type = magic_type.ELEMENTAL
	self.typeOfElement = elementtype
	self.mp = mp

func use(direction: Vector2 = Vector2.ZERO):
	print("elemental magic is being used")
	SignalBus.pause.emit(false)

func is_hovering():
	pass

static func getElementTexture(element: element_type) -> Texture2D:
	match element:
		ElementalMagic.element_type.TERRA:
			return terra
		ElementalMagic.element_type.FROST:
			return frost
		ElementalMagic.element_type.NATURE:
			return nature
		ElementalMagic.element_type.ELECTRICITY:
			return electricity
		ElementalMagic.element_type.SPIRIT:
			return spirit
		ElementalMagic.element_type.METAL:
			return metal
		ElementalMagic.element_type.WATER:
			return water
		ElementalMagic.element_type.FIRE:
			return fire
		ElementalMagic.element_type.WIND:
			return wind
		_: 
			return
