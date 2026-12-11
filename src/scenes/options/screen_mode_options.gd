# @tool, @icon, @static_unload
class_name ScreenModeOptions
extends OptionButton
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var index_to_screen_mode: Array[DisplayServer.WindowMode] = [
	DisplayServer.WindowMode.WINDOW_MODE_WINDOWED,
	DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN,
	];

var screen_mode_to_index: Dictionary[DisplayServer.WindowMode, int] = {
	DisplayServer.WindowMode.WINDOW_MODE_WINDOWED: 0,
	DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN: 1
};

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	self.selected = screen_mode_to_index[DisplayServer.window_get_mode()];

	var item_selected_err := self.item_selected.connect(
		_on_item_selected
	) as Error;

	if item_selected_err:
		push_error("Error when connecting to screen mode selection signal");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_item_selected(index: int) -> void:
	DisplayServer.window_set_mode(self.index_to_screen_mode[index]);

# inner classes
