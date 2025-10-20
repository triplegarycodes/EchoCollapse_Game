extends Node
class_name ObjectPool

var _pool: Dictionary = {}

func preload_scene(path: String, initial: int = 0) -> void:
	if _pool.has(path):
		return
	var packed := load(path)
	_pool[path] = {
		"packed": packed,
		"free": [],
		"used": []
	}
	for i in initial:
		var inst = (packed as PackedScene).instantiate()
		_pool[path]["free"].append(inst)

func acquire(path: String) -> Node:
	var entry = _pool.get(path, null)
	if entry == null:
		preload_scene(path, 0)
		entry = _pool[path]
	var free_list: Array = entry["free"]
	if free_list.size() > 0:
		var n = free_list.pop_back()
		entry["used"].append(n)
		return n
	var inst = (entry["packed"] as PackedScene).instantiate()
	entry["used"].append(inst)
	return inst

func release(path: String, node: Node) -> void:
	var entry = _pool.get(path, null)
	if entry == null: return
	entry["used"].erase(node)
	entry["free"].append(node)
	node.visible = false
