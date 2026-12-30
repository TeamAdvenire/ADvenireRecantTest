extends Item
class_name Weapon

var damageAmmount := 1.0
var mainColor: Color
var subColor: Color

func useSpecialAbility():
	pass

func attack(thingToAttack: Area2D) -> float:
	return damageAmmount
	
func onEquip():
	pass
	
func onAdd():
	GlobalInventory.equipWeapon(self)
