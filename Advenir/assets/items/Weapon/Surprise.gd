extends Broadsword
class_name Surprise

func _init() -> void:
	title = "Surprise"
	description = "What could it be?"
	self.origin = "Found under XMas tree in city"
	self.icon = load("res://assets/items/Weapon/Surprise.gd")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 29
