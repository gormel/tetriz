local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local messages = require "cfg.messages"
local broadcast = require "ludobits.m.broadcast"
local icmp = require "ecs.features.input_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FigureRotator)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        
        local highlited = false
        if evolved.has(cmp.PlacingFigure, cmp.PlacingFigure) then
            if evolved.has(entity, icmp.InputOver) then
                highlited = true
            end
        end

        if highlited ~= evolved.has(entity, cmp.FigureRotatorHighlighted) then
            broadcast.send(messages.SET_ROTATOR_HIGHLIGHTED, { state = highlited })
        end

        if highlited then
            evolved.set(entity, cmp.FigureRotatorHighlighted, true)
        else
            evolved.remove(entity, cmp.FigureRotatorHighlighted)
        end
    end
end

return {
    name = "highlight_rotator_system",
    filter = filter:execute(update):build(),
}