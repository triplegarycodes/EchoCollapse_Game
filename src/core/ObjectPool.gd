extends Node

class_name ObjectPool

@export var max_size: int = 64
@export var scene: PackedScene

var _pool: Array[Node] = []
var _in_use: Array[Node] = []

func _ready() -> void:
	for i in range(max_size):
		if scene:
			var n := scene.instantiate()
			if n is CanvasItem:
				(n as CanvasItem).visible = false
			else:
				n.process_mode = Node.PROCESS_MODE_DISABLED
			_pool.push_back(n)

func acquire() -> Node:
	var n: Node
	if _pool.is_empty():
		n = scene.instantiate()
	else:
		n = _pool.pop_back()
	_in_use.push_back(n)
	if n is CanvasItem:
		(n as CanvasItem).visible = true
	else:
		n.process_mode = Node.PROCESS_MODE_INHERIT
	return n

func release(n: Node) -> void:
	if n in _in_use:
		_in_use.erase(n)
		if n is CanvasItem:
			(n as CanvasItem).visible = false
		else:
			n.process_mode = Node.PROCESS_MODE_DISABLED
		_pool.push_back(n)
