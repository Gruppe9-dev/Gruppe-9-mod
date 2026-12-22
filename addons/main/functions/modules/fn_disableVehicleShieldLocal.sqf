params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle) exitWith {};

private _eventHandlerId = _vehicle getVariable [
    "grp9_mod_vehicleShieldEventHandler",
    -1
];

if (_eventHandlerId >= 0) then {
    _vehicle removeEventHandler ["HandleDamage", _eventHandlerId];
};

_vehicle setVariable [
    "grp9_mod_vehicleShieldEventHandler",
    nil
];
