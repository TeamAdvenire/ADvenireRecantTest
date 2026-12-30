@tool
extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var lightValue := 1.0:
	set(value):
		lightValue = value
		updateLights()

func _ready() -> void:
	for child in get_children():
		if (child is Area2D):
			if !child.is_connected("body_entered", onBodyEntered):
				child.body_entered.connect(onBodyEntered)
			if !child.is_connected("body_exited", onBodyExited):
				child.body_exited.connect(onBodyExited)
		if(!Engine.is_editor_hint()):
			lightValue = 0.0
		else:
			lightValue = 1.0
		



	
func _get_configuration_warnings() -> PackedStringArray:
	var hasWarning := true
	for child in get_children():
		if(child is Area2D):
			hasWarning = false
	if hasWarning:
		return ["missing an area 2d for the room :)"]
	else:
		return []

func onBodyEntered(body: Node2D):
	if !body.has_method("damage"):
		return
	for child in get_children():
		if (child is Torch):
			child.light()
	animation_player.play("light")

func onBodyExited(body: Node2D):
	if !body.has_method("damage"):
		return
	for child in get_children():
		if (child is Torch):
			child.dim()
	animation_player.play("dim")

func updateLights():
	for child in get_children():
		if child is PointLight2D:
			child.energy = lightValue
