local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.AddFigureFotationTicket)
    :include(cmp.FigureRotationTickets)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        
        local value = evolved.get(entity, cmp.FigureRotationTickets)
        local add_value = evolved.get(entity, cmp.AddFigureFotationTicket)

        evolved.set(entity, cmp.FigureRotationTickets, value + add_value)

        --todo: update ui

        evolved.remove(entity, cmp.AddFigureFotationTicket)
    end
end

return {
    name = "add_figure_rotation_tickets_system",
    filter = filter:execute(update):build(),
}