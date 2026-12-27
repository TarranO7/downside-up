extends State
class_name EnemyState

var player : CharacterBody2D
var playerinradius : bool = false
@export var movement_speed : int = 175
@export var enemy : CharacterBody2D
var animation_playing : bool = false
@export var sprite : AnimatedSprite2D
