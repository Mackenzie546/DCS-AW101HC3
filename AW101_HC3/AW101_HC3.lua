-- AW101 HC3 - minimal aircraft database definition
-- Adapted from the aircraft-definition pattern in UH-60L.lua.
-- IMPORTANT: The AW101 EDM model does not exist in this package yet.
-- This file is intended to register the AW101 in DCS's aircraft database.

AW101_HC3 =
{
    Name = "AW101_HC3",
    DisplayName = _("AW101 HC3"),
    Picture = "AW101_HC3.png",
    WorldID = WSTYPE_PLACEHOLDER,

    -- DCS will need a real exported EDM model named AW101_HC3.edm in Shapes
    -- before the aircraft can be spawned and rendered reliably.
    shape_table_data =
    {
        {
            file = "AW101_HC3",
            desrt = "AW101_HC3_destr",
            index = WSTYPE_PLACEHOLDER,
            life = 16,
            vis = 3,
            fire = {300, 2},
            classname = "lLandPlane",
            positioning = "BYNORMAL",
        },
        {
            name = "AW101_HC3_destr",
            file = "AW101_HC3_destr",
            fire = {240, 2},
        },
    },

    mapclasskey = "P0091000020",
    attribute =
    {
        wsType_Air,
        wsType_Helicopter,
        wsType_Cruiser,
        WSTYPE_PLACEHOLDER,
        "Transport helicopters",
        "Refuelable",
    },
    Categories = {},
    Rate = 30,

    -- Initial approximate values; replace with Technical Manual / model data.
    length = 22.8,
    height = 6.6,
    rotor_RPM = 265,
    M_empty = 10500,
    M_nominal = 13500,
    M_max = 15600,
    M_fuel_max = 3000,
    RCS = 10,
    IR_emission_coeff = 0.22,

    -- Approximate placement values only; adjust after model origin is known.
    nose_gear_pos = {-8.0, -2.0, 0},
    nose_gear_wheel_diameter = 0.35,
    tand_gear_max = 0.5,
    main_gear_pos = {2.0, -2.0, 1.6},
    main_gear_wheel_diameter = 0.5,

    V_max = 310,
    V_max_cruise = 278,
    Vy_max = 8,
    H_stat_max_L = 3000,
    H_max = 6000,
    H_stat_max = 3000,
    H_din_two_eng = 5000,
    H_din_one_eng = 2500,
    range = 700,
    flight_time_typical = 180,
    flight_time_maximum = 240,
    Vy_land_max = 8,
    Ny_max = 1.7,

    Sensors = {},
    CanopyGeometry =
    {
        azimuth = {-160.0, 160.0},
        elevation = {-60.0, 90.0},
    },

    rotor_height = 2.0,
    rotor_diameter = 18.6,
    blade_chord = 0.55,
    blades_number = 5,
    blade_area = 5.0,
    fuselage_Cxa0 = 0.45,
    fuselage_Cxa90 = 5.9,
    fuselage_area = 7.0,
    centering = -0.05,
    tail_pos = {-11.0, 2.0, 0},
    tail_fin_area = 4.0,
    tail_stab_area = 3.0,
    thrust_correction = 0.75,
    rotor_MOI = 10000,
    rotor_pos = {0, 2.0, 0},

    is_tanker = false,
    tanker_type = 2,
    air_refuel_receptacle_pos = {0, 0, 0},
    helicopter_hook_pos = {0, -2, 0},
    cargo_radius_in_menu = 2000,

    engines_count = 3,
    engines_nozzles =
    {
        {
            pos = {-2.0, 0.0, -1.0},
            diameter = 0.2,
            engine_number = 1,
            smokiness_level = 0.01,
        },
        {
            pos = {-2.0, 0.0, 1.0},
            diameter = 0.2,
            engine_number = 2,
            smokiness_level = 0.01,
        },
        {
            pos = {-2.0, 0.0, 0.0},
            diameter = 0.2,
            engine_number = 3,
            smokiness_level = 0.01,
        },
    },

    crew_size = 2,
    crew_members =
    {
        [1] =
        {
            ejection_seat_name = 0,
            drop_canopy_name = 0,
            pos = {5.0, 0.5, 0.0},
            ejection_order = 1,
            can_be_playable = true,
            role = "pilot",
            role_display_name = _("Pilot"),
        },
        [2] =
        {
            ejection_seat_name = 0,
            drop_canopy_name = 0,
            pos = {5.0, 0.5, 0.0},
            ejection_order = 2,
            can_be_playable = true,
            role = "instructor",
            role_display_name = _("Co-Pilot"),
        },
    },

    HumanRadio =
    {
        frequency = 116.0,
        editable = true,
        minFrequency = 30.0,
        maxFrequency = 399.975,
        modulation = MODULATION_AM,
    },

    Tasks =
    {
        aircraft_task(Transport),
        aircraft_task(Reconnaissance),
    },
    DefaultTask = aircraft_task(Transport),

    LandRWCategories =
    {
        [1] = { Name = "HelicopterCarrier" },
        [2] = { Name = "AircraftCarrier" },
    },
    TakeOffRWCategories =
    {
        [1] = { Name = "HelicopterCarrier" },
        [2] = { Name = "AircraftCarrier" },
    },
}

add_aircraft(AW101_HC3)
