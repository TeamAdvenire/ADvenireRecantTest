extends Broadsword
class_name IronBroadsword

func _init() -> void:
	title = "Iron Broadsword"
	description = "A common sword travelers may carry on travels."
	self.origin = "Rarely found in camps or from bodies. Can be crafted." 
	self.icon = load("res://assets/items/Weapon/IronBroadsword.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 7
