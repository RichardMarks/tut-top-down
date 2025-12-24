extends Area2D

const POTION_SCENE = preload("res://potion.tscn")
const COIN_SCENE = preload("res://coin.tscn")

@export var damage: int = 2

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("die"):
		body.die(damage)


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player_weapon"):
		var num: int = randi_range(1, 10)
		if num < 5:
			drop_loot(POTION_SCENE)
		elif num == 5:
			drop_loot(COIN_SCENE)
			drop_loot(POTION_SCENE)
		else:
			drop_loot(COIN_SCENE)
		queue_free.call_deferred()


func drop_loot(loot_type) -> void:
	var loot = loot_type.instantiate()
	get_tree().root.add_child.call_deferred(loot)
	loot.global_position = global_position + Vector2.ONE * randf_range(-16, 16)
