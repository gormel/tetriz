local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local messages = require "cfg.messages"
local broadcast = require "ludobits.m.broadcast"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.Score)
    :include(cmp.AddScore)
    :include(cmp.FigureRotationTicketScoreAccumulator)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        local add_value = evolved.get(entity, cmp.AddScore)
        local value = evolved.get(entity, cmp.Score)
        evolved.set(entity, cmp.Score, value + add_value)

        local accumulated = evolved.get(entity, cmp.FigureRotationTicketScoreAccumulator)
        accumulated = accumulated + add_value
        local new_tickets = 0
        while accumulated > cfg.rotations.score_to_new_ticket do
            accumulated = accumulated - cfg.rotations.score_to_new_ticket
            new_tickets = new_tickets + 1
        end

        if new_tickets > 0 then
            evolved.set(cmp.FigureRotationTickets, cmp.AddFigureFotationTicket, new_tickets)
        end

        evolved.set(entity, cmp.FigureRotationTicketScoreAccumulator, accumulated)

        evolved.remove(entity, cmp.AddScore)
        broadcast.send(messages.SET_SCORE, { value = value + add_value, add_value = add_value })
    end
end

return {
    name = "add_score_system",
    filter = filter:execute(update):build(),
}