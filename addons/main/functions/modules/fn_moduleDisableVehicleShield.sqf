params [
    ["_logic", objNull, [objNull]],
    ["_units", [], [[]]],
    ["_activated", true, [true]]
];

if (!isServer) exitWith {};

private _requesterOwner = if (isNull _logic) then {0} else {owner _logic};
private _notify = {
    params ["_message", "_success"];

    if (_requesterOwner > 0) then {
        ["Disable Vehicle Shield", _message, _success] remoteExecCall [
            "grp9_mod_fnc_clientModuleFeedback",
            _requesterOwner
        ];
    };
};

if (!_activated) exitWith {
    ["Module was not activated.", false] call _notify;
    if (!isNull _logic) then {
        deleteVehicle _logic;
    };
};

private _candidates = [];
private _attachedObject = attachedTo _logic;

if (!isNull _attachedObject) then {
    _candidates pushBackUnique _attachedObject;
};

{
    if (!isNull _x) then {
        _candidates pushBackUnique _x;
    };
} forEach (_units + synchronizedObjects _logic);

private _vehicles = _candidates select {
    _x isKindOf "AllVehicles" && {!(_x isKindOf "Man")}
};
private _vehicle = _vehicles param [0, objNull];

if (isNull _vehicle) exitWith {
    ["Attach the module to a vehicle.", false] call _notify;
    if (!isNull _logic) then {
        deleteVehicle _logic;
    };
};

private _jipId = format ["grp9_mod_vehicleShield_%1", netId _vehicle];
_vehicle setVariable ["grp9_mod_vehicleShieldEnabled", false, true];
[_vehicle] remoteExecCall ["grp9_mod_fnc_disableVehicleShieldLocal", 0, _jipId];

private _vehicleName = getText (configOf _vehicle >> "displayName");
[
    format ["Vehicle shield disabled for %1.", _vehicleName],
    true
] call _notify;

diag_log format [
    "[grp9_mod] Vehicle shield disabled. vehicle=%1 net_id=%2 requester_owner=%3",
    typeOf _vehicle,
    netId _vehicle,
    _requesterOwner
];

deleteVehicle _logic;
