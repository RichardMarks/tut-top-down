extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("collect_item"):
		body.collect_item(self.get_meta("item"))
		queue_free()
