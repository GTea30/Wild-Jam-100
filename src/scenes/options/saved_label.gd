# @tool, @icon, @static_unload
class_name SavedLabel
extends Label
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var opacity: float:
	set(new_opacity):
		opacity = new_opacity;
		self.add_theme_color_override("font_color", Color(1, 1, 1, self.opacity));

var countdown: float = 0;

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	self.opacity = 0;
	var config_manager_saved_err := ConfigManager.saved.connect(
		_on_config_manager_saved
	) as Error;

	if config_manager_saved_err:
		push_error("Error when connecting to config manager saved signal");

func _process(delta: float) -> void:
	if self.countdown > 0:
		self.countdown -= delta;

	if self.opacity >= 0 && countdown <= 0:
		self.opacity -= (delta);

#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_config_manager_saved() -> void:
	self.countdown = 1;
	self.opacity = 1;

# inner classes
