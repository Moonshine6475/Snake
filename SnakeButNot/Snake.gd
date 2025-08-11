extends Node2D

@onready var map = $TileMap
@onready var timer = $Timer

var snek = []

var score : int =0
var game_ended = false

var has_apple = false

var last_dir = Vector2.ZERO
var next_dir = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready():
	snek = [Vector2(-9,-1)]
	map.set_cell(0, snek[0], 3, Vector2(0,0), 0)
	spawn_apple()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var dir = Vector2.ZERO
	if Input.is_action_just_pressed("ui_s"):
		dir = Vector2(0, 1)
	elif Input.is_action_just_pressed("ui_d"):
		dir = Vector2(1,0)
	elif Input.is_action_just_pressed("ui_a"):
		dir = Vector2(-1,0)
	elif Input.is_action_just_pressed("ui_w"):
		dir = Vector2(0,-1)
	
	if game_ended == false and last_dir != dir *-1 and dir != Vector2.ZERO:
		$Timer.stop()
		$Timer.start()
		next_dir = dir
		_on_timer_timeout()


func _on_timer_timeout():
	if next_dir == Vector2.ZERO:
		$Timer.stop()
		return
	
	var head = snek[-1]
	var last = snek[0]
	
	var next = head + next_dir
	snek.append(next)
	
	var next_cell = map.get_cell_source_id(0, next, false)
	if next_cell == 1 or next_cell == 3:
		game_ended = true
		next_dir = Vector2.ZERO
		print(score)
		return
	elif next_cell == 2:
		map.set_cell(0, last, 2, Vector2(0,0), 0)
		snek.pop_at(0)
		map.set_cell(0, next, 3, Vector2(0,0), 0)
	else:
		map.set_cell(0, next, 3, Vector2(0,0), 0)
		has_apple = false
		score += 1
		spawn_apple()
	last_dir = next_dir

 # (-17, -9) to (16, 8)
func spawn_apple():
	if !has_apple:
		var green = Vector2(-20, 20)
		var generate = false;
		while !generate:
			green = Vector2(randi_range(-17, 16), randi_range(-9,8))
			if map.get_cell_source_id(0, green, false) == 2:
				map.set_cell(0, green, 4, Vector2(0, 0), 0)
				return
