extends Node

func play_3d(stream: AudioStream, position: Vector3, volume_db: float = 0.0) -> void:
	var p := AudioStreamPlayer3D.new()
	p.stream = stream
	p.global_position = position
	p.volume_db = volume_db
	get_tree().root.add_child(p)
	p.play()
	p.finished.connect(p.queue_free)
