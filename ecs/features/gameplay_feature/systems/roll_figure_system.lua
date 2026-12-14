local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FigureSpawner)
    :include(cmp.RollFigure)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        evolved.remove(entity, cmp.RollFigure)

        local total_weight = 0
        for _, figure_cfg in ipairs(cfg.figures) do
            total_weight = total_weight + figure_cfg.weight
        end

        local figure_idx = nil
        local roll = math.random() * total_weight
        local iterator = 0
        for idx, figure_cfg in ipairs(cfg.figures) do
            if roll < iterator + figure_cfg.weight then
                figure_idx = idx
                break
            end
            iterator = iterator + figure_cfg.weight
        end

        if figure_idx ~= nil then
            local roll_cfg = cfg.figures[figure_idx];
            evolved.set(entity, cmp.SourceFigureCfg, roll_cfg)
            evolved.set(entity, cmp.AttachFigure, {
                cfg = roll_cfg,
                factory = cfg.field.tile_factory,
                center = true,
            })
        else
            error("ERROR: Cannot roll figure")
        end
    end
end

return {
    name = "roll_figure_system",
    filter = filter:execute(update):build(),
}