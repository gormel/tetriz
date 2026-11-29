local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.SetFigureRotationTickets)
    :include(cmp.FigureRotationTickets)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        
        local new_value = evolved.get(entity, cmp.SetFigureRotationTickets)

        evolved.set(entity, cmp.FigureRotationTickets, new_value)

        --todo: update ui

        evolved.remove(entity, cmp.SetFigureRotationTickets)
    end
end

return {
    name = "set_figure_rotation_tickets_system",
    filter = filter:execute(update):build(),
}