@tool
# @icon, @static_unload
class_name AudioOptions
extends Node
# ## doc comment

# signals
# enums
enum VolumeTarget {
	MASTER,
	SFX,
	MUSIC,
}
# constants
# static variables
# @export variables
@export var target: VolumeTarget:
	set(new_target):
		target = new_target;
		if self.label:
			self.label.text = "%s Volume" % self.target_to_string[self.target];

# remaining regular variables
var target_to_string: Array[String] = [
	"Master",
	"SFX",
	"Music"
];

# @onready variables
@onready var volume_slider: HSlider = %HSlider;
@onready var mute_box: CheckButton = %CheckBox;
@onready var label: Label = %Label;

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	if !Engine.is_editor_hint():
		self.volume_slider.value = AudioServer.get_bus_volume_linear(self.target);
		self.mute_box.button_pressed = AudioServer.is_bus_mute(self.target);

		var volume_slider_value_changed_err := (
			self.volume_slider.value_changed.connect(
				_on_volume_slider_value_changed
			) as Error
		);
		if volume_slider_value_changed_err:
			push_error("Error when connecting to volume slider");

		var mute_box_err := (
			self.mute_box.toggled.connect(_on_mute_box_toggled) as Error
		);
		if mute_box_err:
			push_error("Error when connecting to mute box");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks

func _on_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(self.target, value);

func _on_mute_box_toggled(toggled_on: bool) -> void:
	AudioServer.set_bus_mute(self.target, toggled_on);

# inner classes
