extends Greatsword
class_name RoyalWarAxe

func _init() -> void:
	title = "Royal War Axe"
	description = "An axe used by Leisterian Knights"
	self.origin = "Dropped by certain enemies. Found in major cities"
	self.icon = load("res://assets/items/Weapon/RoyalWarAxe.png")
	self.mainColor = Color("b8c8cb")
	self.subColor =  Color("791b7d")
	self.damageAmmount = 20
