extends Broadsword
class_name RoyalBroadsword

func _init() -> void:
	title = "Royal Broadsword"
	description = "A broadsword used by Leisterian Knights"
	self.origin = "Dropped by certain enemies. Found in major cities"
	self.icon = load("res://assets/items/Weapon/RoyalBroadsword.png")
	self.mainColor = Color("b8c8cb")
	self.subColor =  Color("791b7d")
	self.damageAmmount = 15
