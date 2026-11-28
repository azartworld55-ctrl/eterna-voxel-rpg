-- Starter materials and equipment. Custom icons and balance are planned for a later pass.
minetest.register_craftitem("eterna:wooden_rod", {
    description = "Wooden Rod",
    inventory_image = "unknown_item.png",
    stack_max = 99,
})

minetest.register_tool("eterna:field_pick", {
    description = "Field Pick",
    inventory_image = "unknown_item.png",
    tool_capabilities = {
        full_punch_interval = 1.4,
        max_drop_level = 1,
        groupcaps = {
            cracky = {times = {[1] = 4.0, [2] = 2.0, [3] = 1.0}, uses = 40, maxlevel = 1},
        },
        damage_groups = {fleshy = 2},
    },
})
minetest.register_tool("eterna:traveler_blade", {
    description = "Traveler's Blade",
    inventory_image = "unknown_item.png",
    tool_capabilities = {
        full_punch_interval = 1.0,
        max_drop_level = 0,
        groupcaps = {},
        damage_groups = {fleshy = 4},
    },
})
minetest.register_craft({
    output = "eterna:field_pick",
    recipe = {
        {"eterna:glow_crystal", "eterna:glow_crystal", "eterna:glow_crystal"},
        {"", "eterna:wooden_rod", ""},
        {"", "eterna:wooden_rod", ""},
    },
})
minetest.register_craft({
    output = "eterna:traveler_blade",
    recipe = {
        {"eterna:glow_crystal"},
        {"eterna:glow_crystal"},
        {"eterna:wooden_rod"},
    },
})
