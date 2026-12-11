# @tool, @icon, @static_unload
class_name StartButton
extends Button
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var game_scene := preload("uid://fmcq6ig7uclb");

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	var pressed_error := self.pressed.connect(_on_pressed) as Error;
	if pressed_error:
		push_error("Error when connecting to start button being pressed");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_pressed() -> void:
	SceneManager.replace_top_scene(game_scene);
#
# inner classes
