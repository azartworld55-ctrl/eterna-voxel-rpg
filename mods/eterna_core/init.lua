-- ETERNA core entry point.
local modpath = minetest.get_modpath("eterna_core")
dofile(modpath .. "/nodes.lua")
dofile(modpath .. "/items.lua")
dofile(modpath .. "/player.lua")
dofile(modpath .. "/worldgen.lua")
minetest.log("action", "[ETERNA] Core systems loaded.")
