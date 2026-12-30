@tool
extends Node2D
class_name Torch

@onready var flame: AnimatedSprite2D = $flame
@onready var base: Sprite2D = $base

const TORCH_CENTER = preload("res://assets/tiles/DungeonDeco/torchCenter.tres")
const TORCH_RIGHT = preload("res://assets/tiles/DungeonDeco/torchRight.tres")
const TORCH_LEFT = preload("res://assets/tiles/DungeonDeco/torchLeft.tres")

enum torch_type {LEFT, CENTER, RIGHT}

@export var torchType: torch_type:
	set(value):
		torchType = value
		on_torch_change()

func _ready() -> void:
	on_torch_change()
	
	
func on_torch_change():
	if !base:
		return
	if torchType == torch_type.LEFT:
		base.texture = TORCH_LEFT
	elif torchType == torch_type.CENTER:
		base.texture = TORCH_CENTER
	elif torchType == torch_type.RIGHT:
		base.texture = TORCH_RIGHT
	


func _on_flame_animation_finished() -> void:
	if flame.animation.begins_with("lite"):
		flame.play("normal")

func light():
	flame.play("lite")
	
func dim():
	flame.play("out")
