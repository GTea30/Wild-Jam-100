# @tool, @icon, @static_unload
class_name StateMachine
extends RefCounted
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var state_array: Array[State];

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
func _init(initial_state: State) -> void:
	self.state_array.push_back(initial_state);

#    remaining virtual methods
# overridden custom methods
# remaining public methods
func update_current_state(delta: float) -> void:
	self.state_array[-1].update(delta);

func physics_update_current_state(delta: float) -> void:
	self.state_array[-1].physics_update(delta);

func push_state(new_state: State)	 -> void:
	self.state_array.push_back(new_state);
	self._enter_top_state();

func get_state_ref() -> State:
	return self.state_array[-1];

func leave_current_state() -> void:
	var last_state: State = self.state_array.pop_back();
	last_state.exit();
	last_state.leave_state.disconnect(_on_current_state_leave_state);

# remaining private methods
func _enter_top_state() -> void:
	self.state_array[-1].enter();
	var err: Error = self.state_array[-1].leave_state.connect(_on_current_state_leave_state) as Error;
	if err:
		printerr(err);

# remaining signal callbacks
func _on_current_state_leave_state() -> void:
	leave_current_state()

# inner classes
