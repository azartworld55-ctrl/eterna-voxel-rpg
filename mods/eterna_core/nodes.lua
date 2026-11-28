-- First ETERNA terrain blocks. The engine unknown texture is a temporary placeholder.
local placeholder = "unknown_node.png"

minetest.register_node("eterna:verdant_grass", {
    description = "Verdant Grass",
    tiles = {placeholder},
    groups = {crumbly = 3, soil = 1, oddly_breakable_by_hand = 1},
})
minetest.register_node("eterna:rich_soil", {
    description = "Rich Soil",
    tiles = {placeholder},
    groups = {crumbly = 3, soil = 1, oddly_breakable_by_hand = 1},
})
minetest.register_node("eterna:weathered_stone", {
    description = "Weathered Stone",
    tiles = {placeholder},
    groups = {cracky = 3, stone = 1},
})
minetest.register_node("eterna:pale_sand", {
    description = "Pale Sand",
    tiles = {placeholder},
    groups = {crumbly = 3, falling_node = 1, sand = 1},
})
minetest.register_node("eterna:deepstone", {
    description = "Deepstone",
    tiles = {placeholder},
    groups = {cracky = 2, stone = 1},
})
minetest.register_node("eterna:glow_crystal_ore", {
    description = "Glow Crystal Ore",
    tiles = {placeholder},
    groups = {cracky = 2},
    drop = "eterna:glow_crystal",
    light_source = 4,
})
minetest.register_craftitem("eterna:glow_crystal", {
    description = "Glow Crystal",
    inventory_image = "unknown_item.png",
    stack_max = 99,
})
