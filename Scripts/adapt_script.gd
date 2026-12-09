extends Node

@export var animation: AnimationPlayer;
@export var animation_name: String;


signal W_signal;
signal A_signal;
signal S_signal;
signal D_signal;
signal Mute_signal;
signal Interact;

#config de audio
var volume_modifier: float = 5.0;
var curr_volume:float = 0.0;
var bus_index = AudioServer.get_bus_index("Master")
var min_vol = -50.0
var max_vol = 15.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("CONFIRM"):
		Interact.emit();
	if Input.is_action_just_pressed("UP"):
		W_signal.emit();
	if Input.is_action_just_pressed("DOWN"):
		S_signal.emit();
	if Input.is_action_just_pressed("LEFT"):
		A_signal.emit();
	if Input.is_action_just_pressed("RIGHT"):
		D_signal.emit();
	if Input.is_action_just_pressed("LISTEN"):
		animation.play(animation_name);
	if Input.is_action_just_pressed("TUTORIAL"):
		if get_tree().current_scene.name == "Tutorial":
			print("você já está no tutorial");
		else:
			get_tree().change_scene_to_file("res://Scenes/adapted_scenes/tutorial.tscn");
	
	if Input.is_action_just_pressed("MUTE"):
		Mute_signal.emit();
		
	if Input.is_action_just_pressed("VOLUP") and (curr_volume + volume_modifier) <= max_vol:
		curr_volume += volume_modifier
		AudioServer.set_bus_volume_db(bus_index,curr_volume)
	if Input.is_action_just_pressed("VOLDOWN") and (curr_volume + volume_modifier) >= min_vol:
		curr_volume -= volume_modifier
		AudioServer.set_bus_volume_db(bus_index,curr_volume)
		
