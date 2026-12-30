extends Greatsword
class_name IronGreatsword

func _init() -> void:
	title = "Iron Greatsword"
	description = "" #TBD
	self.origin = "Rarely found in camps or from bodies. Can be crafted. "
	self.icon = load("res://assets/items/Weapon/IronGreatsword.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 12
