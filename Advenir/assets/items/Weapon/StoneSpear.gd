extends Spear
class_name StoneSpear

func _init() -> void:
	title = "Stone Spear"
	description = "" #TBD
	self.origin = "Crafted"
	self.icon = load("res://assets/items/Weapon/StoneSpear.png")
	self.mainColor = Color("6e6e6e")
	self.subColor =  Color("343434")
	self.spearColor =  Color("131313")
	self.damageAmmount = 2
