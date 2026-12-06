-- AW101 HC3 - Stage 2.1 registration test
-- Minimal aircraft registration with the same Options-table structure as the UH-60L reference.
-- This is a diagnostic package; it is not yet a flyable aircraft.

local self_ID = "AW101_HC3"

declare_plugin(self_ID,
{
    dirName       = current_mod_path,
    displayName   = _("AW101 HC3"),
    developerName = "AW101 HC3 Project",
    installed     = true,
    fileMenuName  = _("AW101 HC3"),
    version       = "0.2.1",
    state         = "installed",
    info          = _("AW101 HC3 standalone development aircraft."),

    Skins = {},
    Missions = {},
    LogBook =
    {
        {
            name = _("AW101 HC3"),
            type = "AW101_HC3",
        },
    },
    InputProfiles =
    {
        ["AW101_HC3"] = current_mod_path .. "/Input",
    },
    Options =
    {
        {
            name = _("AW101 HC3"),
            nameId = "AW101_HC3",
            dir = "Options",
            CLSID = "{AW101_HC3 options}",
        },
    },
    load_immediately = true,
})

mount_vfs_model_path(current_mod_path .. "/Shapes")
mount_vfs_texture_path(current_mod_path .. "/Textures")
mount_vfs_liveries_path(current_mod_path .. "/Liveries")

dofile(current_mod_path .. "/AW101_HC3.lua")

plugin_done()
