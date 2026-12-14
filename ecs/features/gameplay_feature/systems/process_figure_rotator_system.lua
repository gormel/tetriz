local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local icmp = require "ecs.features.input_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FigureRotator)
    :include(cmp.FigureCursorTarget)
    :include(icmp.InputRelease)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        evolved.remove(entity, icmp.InputRelease)
        if evolved.has(cmp.PlacingFigure, cmp.PlacingFigure) then
            local tickets = evolved.get(cmp.FigureRotationTickets, cmp.FigureRotationTickets)
            if tickets > 0 then
                local figure = evolved.get(cmp.PlacingFigure, cmp.PlacingFigure)

                if evolved.has(figure.figure, cmp.FigureSourceRef) then
                    local source_ety = evolved.get(figure.figure, cmp.FigureSourceRef)
                    local rotator = evolved.get(entity, cmp.FigureRotator)
                    evolved.set(source_ety, cmp.RotateFigure, { clockwise = rotator.clockwise })

                    evolved.set(cmp.FigureRotationTickets, cmp.AddFigureFotationTicket, -1)
                end
            end
        end
    end
end

return {
    name = "process_figure_rotator_system",
    filter = filter:execute(update):build(),
}