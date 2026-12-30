extends Broadsword
class_name StellarWind

func _init() -> void:
	title = "Stellar Wind"
	description = "A Stellar windf" #TBD
	self.origin = "Crafted after completing Leister Epilogue quest"
	self.icon = load("res://assets/items/Weapon/StellarWind.png")
	self.mainColor = Color.WHITE
	self.subColor =  Color.WHITE
	self.damageAmmount = 34
