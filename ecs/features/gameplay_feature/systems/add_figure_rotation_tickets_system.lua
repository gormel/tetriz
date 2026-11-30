local evolved = require "lib.evolved"
local broadcast = require "ludobits.m.broadcast"
local messages = require "cfg.messages"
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
        local new_value = math.min(value + add_value, cfg.rotations.max_tickets)

        evolved.set(entity, cmp.FigureRotationTickets, new_value)

        local delta = new_value - value
        if delta ~= 0 then
            broadcast.send(messages.SET_ROTATION_TICKETS, { value = new_value, delta = delta })
        end

        evolved.remove(entity, cmp.AddFigureFotationTicket)
    end
end

return {
    name = "add_figure_rotation_tickets_system",
    filter = filter:execute(update):build(),
}