local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.RotateFigure)
    :include(cmp.FigureCfg)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        local rotate = evolved.get(entity, cmp.RotateFigure)
        
        local now_cfg = evolved.get(entity, cmp.FigureCfg)
        local new_id = nil

        for _, path in ipairs(cfg.rotations.rotation_paths) do
            for idx, id in ipairs(path) do
                if id == now_cfg.id then
                    local delta = 0
                    if not rotate.clockwise then
                        delta = -2
                    end

                    new_id = path[(idx + delta) % #path + 1]
                    break
                end
            end

            if new_id ~= nil then
                break
            end
        end

        if new_id ~= nil then
            print("++++rot", now_cfg.id, "->", new_id)
            for _, new_cfg in ipairs(cfg.figures) do
                if new_cfg.id == new_id then
                    evolved.set(entity, cmp.SourceFigureCfg, new_cfg)
                    evolved.set(entity, cmp.AttachFigure, {
                        cfg = new_cfg,
                        factory = cfg.field.tile_factory,
                        center = true,
                    })
                    break
                end
            end
        end

        evolved.remove(entity, cmp.RotateFigure)
    end
end

return {
    name = "rotate_figure_system",
    filter = filter:execute(update):build(),
}