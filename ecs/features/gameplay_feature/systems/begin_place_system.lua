local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local dcmp = require "ecs.features.drag_feature.components"
local gcmp = require "ecs.features.gameobject_feature.components"
local icmp = require "ecs.features.input_feature.components"
local gocmp = require "ecs.features.gameobject_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"


local filter = evolved.builder()
    :include(cmp.FigureSpawner)
    :include(cmp.FigureSpawnerCfg)
    :include(cmp.SourceFigureCfg)
    :include(gcmp.GameobjectId)
    :include(icmp.InputPress)
    :include(icmp.InputPosition)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        evolved.remove(entity, icmp.InputPress)
        local url = evolved.get(entity, cmp.FigureSpawner)
        local figure_cfg = evolved.get(entity, cmp.SourceFigureCfg)

        local id = evolved.get(entity, gcmp.GameobjectId)
        if go.exists(id) then
            local spawner_cfg = evolved.get(entity, cmp.FigureSpawnerCfg)
            local pos = go.get_position(id)

            local in_drag = evolved.id()
            evolved.set(in_drag, gcmp.GameobjectCreate, { url = url, position = pos })
            evolved.set(in_drag, gocmp.SetLayer, cfg.layers.PLACING_TILE)
            evolved.set(in_drag, dcmp.BeginDrag, { dx = spawner_cfg.cursor_offset.x, dy = spawner_cfg.cursor_offset.y, dz = pos.z })
            evolved.set(in_drag, dcmp.Draggable, true)
            evolved.set(in_drag, cmp.AttachFigure, { cfg = figure_cfg, factory = cfg.field.tile_factory })
            evolved.set(in_drag, cmp.FigureSourceRef, entity)
            evolved.set(in_drag, cmp.FigureCursor, true)

            local placeholder = evolved.id()
            evolved.set(placeholder, gocmp.SetLayer, cfg.layers.DISABLED)
            evolved.set(placeholder, cmp.FigurePlaceholder, true)
            evolved.set(placeholder, gcmp.GameobjectCreate, { url = url, position = pos, scale = vmath.vector3(1.5, 1.5, 1) })
            evolved.set(placeholder, cmp.AttachFigure, { cfg = figure_cfg, factory = cfg.field.tile_placeholder_factory })

            evolved.set(cmp.PlacingFigure, cmp.PlacingFigure, { figure = in_drag, placeholder = placeholder })
        end
    end
end

return {
    name = "begin_place_system",
    filter = filter:execute(update):build(),
}