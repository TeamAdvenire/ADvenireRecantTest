extends Area2D
class_name Sword

func _on_area_entered(area: Area2D) -> void:
	if(area.has_method("doDamage")):
		area.doDamage(GlobalInventory.getEquippedWeapon().attack(area))
