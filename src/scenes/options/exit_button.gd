# @tool, @icon, @static_unload
class_name ExitButton
extends Button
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
func _ready() -> void:
	var pressed_err := self.pressed.connect(_on_pressed) as Error;
	if pressed_err:
		push_error("Error on connecting to exit button in options");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_pressed() -> void:
	SceneManager.remove_top_scene();

# inner classes
