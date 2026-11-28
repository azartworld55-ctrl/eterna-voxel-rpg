-- Initial biome definitions; terrain shape and caves are handled by Luanti mapgen.
minetest.register_biome({
    name = "eterna:verdant_reach",
    node_top = "eterna:verdant_grass",
    depth_top = 1,
    node_filler = "eterna:rich_soil",
    depth_filler = 3,
    node_stone = "eterna:weathered_stone",
    node_water = "mapgen_water_source",
    node_river_water = "mapgen_river_water_source",
    y_min = 1, y_max = 31000,
    heat_point = 50, humidity_point = 60,
})
minetest.register_biome({
    name = "eterna:ashen_highlands",
    node_top = "eterna:weathered_stone",
    depth_top = 1,
    node_filler = "eterna:deepstone",
    depth_filler = 3,
    node_stone = "eterna:deepstone",
    node_water = "mapgen_water_source",
    node_river_water = "mapgen_river_water_source",
    y_min = 30, y_max = 31000,
    heat_point = 25, humidity_point = 25,
})
minetest.register_biome({
    name = "eterna:pale_shores",
    node_top = "eterna:pale_sand",
    depth_top = 2,
    node_filler = "eterna:pale_sand",
    depth_filler = 4,
    node_stone = "eterna:weathered_stone",
    node_water = "mapgen_water_source",
    node_river_water = "mapgen_river_water_source",
    y_min = -2, y_max = 8,
    heat_point = 70, humidity_point = 35,
})

-- Crystal deposits make the first resource useful without requiring another mod.
minetest.register_ore({
    ore_type = "scatter",
    ore = "eterna:glow_crystal_ore",
    wherein = "eterna:weathered_stone",
    clust_scarcity = 18 * 18 * 18,
    clust_num_ores = 3,
    clust_size = 3,
    y_min = -256,
    y_max = -8,
})
