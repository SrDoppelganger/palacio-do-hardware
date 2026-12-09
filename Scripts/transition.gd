extends Node

@onready var animation: AnimationPlayer = $"../AnimationPlayer"

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "boss_intro":
		get_tree().change_scene_to_file("res://Scenes/quiz.tscn");
