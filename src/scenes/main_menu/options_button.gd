# @tool, @icon, @static_unload
class_name OptionsButton
extends Button
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var options_scene: = preload("uid://c6jj3im1rxr2m");

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	var pressed_error := self.pressed.connect(_on_pressed) as Error;
	if pressed_error:
		push_error("Error when connecting to options button being pressed");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_pressed() -> void:
	SceneManager.push_scene(options_scene);

# inner classes
