local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local messages = require "cfg.messages"
local broadcast = require "ludobits.m.broadcast"
local gocmp = require "ecs.features.gameobject_feature.components"
local icmp = require "ecs.features.input_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FigureRotator)
    :include(gocmp.GameobjectId)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        
        local highlited = false
        if evolved.has(cmp.PlacingFigure, cmp.PlacingFigure) then
            if evolved.has(entity, cmp.FigureCursorTarget) then
                highlited = true
            end
        end

        if highlited ~= evolved.has(entity, cmp.FigureRotatorHighlighted) then
            local id = evolved.get(entity, gocmp.GameobjectId)
            broadcast.send(messages.SET_ROTATOR_HIGHLIGHTED, { state = highlited, id = id })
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