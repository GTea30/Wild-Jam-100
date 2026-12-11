# @tool, @icon, @static_unload
class_name VideoConfig
extends Node
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
#    _ready()
#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
func get_config(config: ConfigFile) -> void:
	self._get_resolution(config);
	self._get_window_mode(config);
	pass;

func set_config(config: ConfigFile) -> void:
	self._set_resolution(config)
	pass;

# remaining private methods
func _get_resolution(config: ConfigFile) -> void:
	var new_value: Vector2i = config.get_value(
		"Video",
		"resolution",
		Vector2i(0, 0)
	);
	if !new_value:
		self._set_resolution(config);
		return;

	DisplayServer.window_set_size(new_value);
	self.get_tree().root.content_scale_size = new_value;

func _set_resolution(config: ConfigFile) -> void:
	var new_resolution: Vector2i = DisplayServer.window_get_size();
	config.set_value("Video", "resolution", new_resolution);

func _get_window_mode(config: ConfigFile) -> void:
	var new_value: DisplayServer.WindowMode = config.get_value(
		"Video",
		"window_mode",
		-1
	);
	if new_value == -1:
		self._set_window_mode(config);
		return;

	DisplayServer.window_set_mode(new_value);

func _set_window_mode(config: ConfigFile) -> void:
	var new_window_mode: DisplayServer.WindowMode = (
		DisplayServer.window_get_mode()
	);

	config.set_value("Video", "window_mode", new_window_mode);

# remaining signal callbacks
# inner classes
