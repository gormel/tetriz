local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local ccmp = require "ecs.features.core_feature.components"
local gocmp = require "ecs.features.gameobject_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FigureCursor)
    :include(cmp.ApplyFigureCursor)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        local apply = evolved.get(entity, cmp.ApplyFigureCursor)
        local figure_cfg = evolved.get(apply.figure, cmp.FigureCfg)
        local tile = evolved.get(apply.tile, cmp.FieldTile)
        local field = evolved.get(tile.field, cmp.Field)
        local x, y = utils.field_xy(tile.idx)

        if utils.can_place_figure(figure_cfg, x, y, field) then
            for _, dxdy in ipairs(figure_cfg.points) do
                local idx = utils.field_idx(x + dxdy.x, y + dxdy.y)
                local target_tile_ety = field[idx]
                local target_tile = evolved.get(target_tile_ety, cmp.FieldTile)
                evolved.set(target_tile.body, gocmp.SetLayer, cfg.layers.FIELD_TILE)
                evolved.set(target_tile_ety, cmp.FieldTileBusy, true)
            end

            evolved.set(tile.field, cmp.TryCollapseField, true)

            if evolved.has(apply.figure, cmp.FigureSourceRef) then
                local source_ety = evolved.get(apply.figure, cmp.FigureSourceRef)
                evolved.set(source_ety, cmp.RollFigure, true)
            end

        end
        
        evolved.set(entity, ccmp.Destroy, true)
        evolved.remove(cmp.PlacingFigure, cmp.PlacingFigure)
    end
end

return {
    name = "place_figure_system",
    filter = filter:execute(update):build(),
}