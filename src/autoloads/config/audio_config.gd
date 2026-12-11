# @tool, @icon, @static_unload
class_name AudioConfig
extends Object
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var index_to_property: Array[String] = [
	"master",
	"sfx",
	"music"
];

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
	for i in range(0, AudioServer.bus_count):
		self._get_volume(config, i);
		self._get_mute(config, i);

func set_config(config: ConfigFile) -> void:
	for i in range(0, AudioServer.bus_count):
		self._set_volume(config, i);
		self._set_mute(config, i);


# remaining private methods
func _get_volume(config: ConfigFile, bus: int) -> void:
	var property_name: String = "%s_volume" % self.index_to_property[bus];
	var new_value: float = config.get_value("Audio", property_name, -1);
	if new_value == -1:
		self._set_volume(config, bus);
		return;

	AudioServer.set_bus_volume_linear(bus, new_value);

func _set_volume(config: ConfigFile, bus: int) -> void:
	var property_name: String = "%s_volume" % self.index_to_property[bus];
	config.set_value(
		"Audio",
		property_name,
		AudioServer.get_bus_volume_linear(bus)
	);

func _get_mute(config: ConfigFile, bus: int) -> void:
	var property_name: String = "%s_muted" % self.index_to_property[bus];
	var new_value: int = config.get_value("Audio", property_name, -1);
	if new_value == -1:
		self._set_mute(config, bus);
		return;

	AudioServer.set_bus_mute(bus, bool(new_value));

func _set_mute(config: ConfigFile, bus: int) -> void:
	var property_name: String = "%s_muted" % self.index_to_property[bus];
	config.set_value("Audio", property_name, int(AudioServer.is_bus_mute(bus)));

# remaining signal callbacks
# inner classes
