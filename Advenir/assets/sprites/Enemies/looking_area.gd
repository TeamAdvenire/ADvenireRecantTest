extends Area2D

signal wasPlayerSpotted(boola: bool, body: Node2D)

func _on_body_entered(body: Node2D) -> void:
	if(body.has_method("damage")):
		wasPlayerSpotted.emit(true, body)
		


func _on_body_exited(body: Node2D) -> void:
	if(body.has_method("damage")):
		wasPlayerSpotted.emit(false, body)
