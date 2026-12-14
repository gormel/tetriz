local evolved = require "lib.evolved"
local icmp = require "ecs.features.input_feature.components"
local gocmp = require "ecs.features.gameobject_feature.components"
local ccmp = require "ecs.features.core_feature.components"
local ddcmp = require "ecs.features.drag_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(ddcmp.DragComplete)
    :include(cmp.FigureCfg)
    :include(cmp.FigureCursor)
    :include(gocmp.GameobjectId)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        if (evolved.has(cmp.PlacingFigure, cmp.PlacingFigure)) then
            local placing = evolved.get(cmp.PlacingFigure, cmp.PlacingFigure)
            evolved.set(placing.placeholder, ccmp.Destroy, true);
        end

        if evolved.has(cmp.TargetTile, cmp.TargetTile) and evolved.has(cmp.PlacingFigure, cmp.PlacingFigure) then
            local tile = evolved.get(cmp.TargetTile, cmp.TargetTile)
            local placing = evolved.get(cmp.PlacingFigure, cmp.PlacingFigure)
            evolved.set(entity, cmp.ApplyFigureCursor, { tile = tile, figure = placing.figure })
        else
            evolved.set(entity, ccmp.Destroy, true)
            evolved.remove(cmp.PlacingFigure, cmp.PlacingFigure)
        end
    end
end

return {
    name = "remove_figure_system",
    filter = filter:execute(update):build(),
}