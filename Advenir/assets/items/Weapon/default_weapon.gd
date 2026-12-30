extends Weapon
class_name Default

func _init() -> void:
	title = "Default Weapon"
	description = "Cannonically your fists"
	self.origin = "The developers put this in as the default weapon that you have when you start the game. If you can see this, please report it, because it is a bug. Thank you! :)"
	self.icon = null
	self.mainColor = Color(0,0,0,0)
	self.subColor = Color(0,0,0,0)

func attack(thingToAttack: Area2D) -> float:
	if thingToAttack.has_method("isGrass"):
		return 0.0
	return super.attack(thingToAttack)
