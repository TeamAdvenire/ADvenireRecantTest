extends Broadsword
class_name Violin

func _init() -> void:
	title = "Violin"
	description = "The mightiest of weapons"
	self.origin = "Five Knights at Theisens"
	self.icon = load("res://assets/items/Weapon/Violin.png")
	self.mainColor = Color("8e715a")
	self.subColor = Color("b8c8cb")
	self.damageAmmount = 999999
