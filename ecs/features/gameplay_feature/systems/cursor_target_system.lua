local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local gocmp = require "ecs.features.gameobject_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local RAYCAST_GROUPS = { hash("cursor") }

local filter = evolved.builder()
    :include(cmp.FigureCursor)
    :include(gocmp.GameobjectId)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        local id = evolved.get(entity, gocmp.GameobjectId)
        if go.exists(id) then
            local pos = go.get_position(id)

            pos.z = pos.z - 20
            local end_pos = vmath.vector3(pos)
            end_pos.z = end_pos.z + 20

            local casts = physics.raycast(pos, end_pos, RAYCAST_GROUPS, { all = true })
            if casts ~= nil then
                for _, cast in ipairs(casts) do
                    local ok, cast_entity = pcall(go.get, msg.url(nil, cast.id, "entity_link"), "entity")
                    if ok and evolved.alive(cast_entity) then
                        evolved.set(cast_entity, cmp.FigureCursorTarget, true)
                    end
                end
            end
        end
    end
end

return {
    name = "cursor_target_system",
    filter = filter:execute(update):build(),
}