AW101 HC3 - Stage 2: aircraft registration test
================================================

This package follows the registration pattern from the user's UH-60L.lua:
  * entry.lua declares the plugin, mounts asset folders, and dofiles the
    aircraft definition.
  * AW101_HC3.lua defines the aircraft table and calls add_aircraft().

INSTALL
-------
1. Close DCS.
2. Move the existing AW101_HC3 folder OUT of:
   Saved Games\DCS.openbeta\Mods\aircraft\
   (do not merge old and new versions).
3. Extract this ZIP.
4. Copy the AW101_HC3 folder into:
   Saved Games\DCS.openbeta\Mods\aircraft\
5. Confirm the final path is:
   ...\Mods\aircraft\AW101_HC3\entry.lua
   ...\Mods\aircraft\AW101_HC3\AW101_HC3.lua
6. Start DCS and look in Mission Editor > aircraft selection.

EXPECTATIONS / LIMITATIONS
--------------------------
This is a database-registration test, not a flyable aircraft.
The model EDM, destruction model, aircraft picture, cockpit, and flight
model are not included. DCS may list the aircraft but fail to place/render
it in a mission until the exported model is supplied.

The dimensions, weights, rotor figures, gear points and AI values in
AW101_HC3.lua are provisional placeholders, not verified Technical Manual
data. They are present only to provide the aircraft definition with a
starting set of fields. We should replace them with confirmed values.

If DCS fails to start, remove the AW101_HC3 folder and send the new dcs.log.
If DCS starts but the AW101 does not appear in the Mission Editor, send the
new dcs.log and tell me whether there are any AW101-related errors.
