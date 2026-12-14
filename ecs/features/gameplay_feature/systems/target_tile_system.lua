local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FieldTileBody)
    :include(cmp.FigureCursorTarget)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        local tile = evolved.get(entity, cmp.FieldTileBody)
        evolved.set(cmp.TargetTile, cmp.TargetTile, tile)
    end
end

return {
    name = "target_tile_system",
    filter = filter:execute(update):build(),
}