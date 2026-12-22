params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle) exitWith {};

private _existingEventHandler = _vehicle getVariable [
    "grp9_mod_vehicleShieldEventHandler",
    -1
];

if (_existingEventHandler >= 0) exitWith {};

private _eventHandlerId = _vehicle addEventHandler [
    "HandleDamage",
    {
        params [
            "_vehicle",
            "_selection",
            "_damage",
            "_source",
            "_projectile"
        ];

        private _normalizedSelection = toLowerANSI _selection;
        private _protectedSelections = [
            "",
            "telo",
            "hull",
            "karoserie",
            "hit_hull",
            "hithull",
            "hit_hull_point"
        ];

        if (
            _projectile isEqualTo "SLAMDirectionalMine_Wire_Ammo"
            && {_normalizedSelection isEqualTo ""}
        ) then {
            private _track = selectRandom ["hitltrack", "hitrtrack"];
            _vehicle setHitPointDamage [_track, 1];
        };

        [_damage, 0] select (
            _normalizedSelection in _protectedSelections
        );
    }
];

_vehicle setVariable [
    "grp9_mod_vehicleShieldEventHandler",
    _eventHandlerId
];
