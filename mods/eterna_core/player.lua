-- Progression HUD is deliberately kept in the upper-left, clear of mobile controls.
local XP_PER_LEVEL = 100
local HUD_REFRESH = 1.0
local hud_ids = {}

local function get_level(meta)
    local level = meta:get_int("eterna_level")
    return level > 0 and level or 1
end

local function award_xp(player, amount)
    if not player or not player:is_player() or amount <= 0 then return end
    local meta = player:get_meta()
    local xp = meta:get_int("eterna_xp") + amount
    local level = get_level(meta)
    local leveled_up = false
    while xp >= XP_PER_LEVEL do
        xp = xp - XP_PER_LEVEL
        level = level + 1
        leveled_up = true
    end
    meta:set_int("eterna_xp", xp)
    meta:set_int("eterna_level", level)
    if leveled_up then
        local hp_max = player:get_properties().hp_max or 20
        player:set_hp(math.min(player:get_hp() + 2, hp_max))
        minetest.chat_send_player(player:get_player_name(),
            "[ETERNA] Level up! You reached level " .. level .. ".")
    end
end

local function update_hud(player)
    local ids = hud_ids[player:get_player_name()]
    if not ids then return end
    local meta = player:get_meta()
    local level = get_level(meta)
    local hp_max = player:get_properties().hp_max or 20
    player:hud_change(ids.status, "text",
        "ETERNA  |  Lv. " .. level .. "  |  HP " .. player:get_hp() .. "/" .. hp_max)
    player:hud_change(ids.progress, "text",
        "Experience: " .. meta:get_int("eterna_xp") .. "/" .. XP_PER_LEVEL)
end

minetest.register_on_joinplayer(function(player)
    local meta = player:get_meta()
    if meta:get_int("eterna_initialized") == 0 then
        meta:set_int("eterna_initialized", 1)
        meta:set_int("eterna_level", 1)
        meta:set_int("eterna_xp", 0)
        player:set_hp(20)

        -- Give a small starter kit once, not every time the player reconnects.
        local inv = player:get_inventory()
        inv:add_item("main", "eterna:field_pick")
        inv:add_item("main", "eterna:traveler_blade")
        inv:add_item("main", "eterna:wooden_rod 4")
        minetest.chat_send_player(player:get_player_name(),
            "[ETERNA] Welcome, traveler. Your starter tools are in your inventory.")
    end

    hud_ids[player:get_player_name()] = {
        status = player:hud_add({
            hud_elem_type = "text",
            position = {x = 0.02, y = 0.04},
            offset = {x = 0, y = 0},
            text = "ETERNA",
            alignment = {x = 0, y = 0},
            scale = {x = 100, y = 20},
            number = 0xE8F0D8,
        }),
        progress = player:hud_add({
            hud_elem_type = "text",
            position = {x = 0.02, y = 0.075},
            offset = {x = 0, y = 0},
            text = "Experience: 0/100",
            alignment = {x = 0, y = 0},
            scale = {x = 100, y = 20},
            number = 0xD5DCE8,
        }),
    }
    update_hud(player)
end)

minetest.register_on_leaveplayer(function(player)
    hud_ids[player:get_player_name()] = nil
end)

local elapsed = 0
minetest.register_globalstep(function(dtime)
    elapsed = elapsed + dtime
    if elapsed < HUD_REFRESH then return end
    elapsed = 0
    for _, player in ipairs(minetest.get_connected_players()) do
        update_hud(player)
    end
end)

minetest.register_on_dignode(function(pos, oldnode, digger)
    if digger and digger:is_player() then award_xp(digger, 2) end
end)

minetest.register_on_respawnplayer(function(player)
    player:set_hp(20)
    return false
end)

eterna = eterna or {}
eterna.award_xp = award_xp
