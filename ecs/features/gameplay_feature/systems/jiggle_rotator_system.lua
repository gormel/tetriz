local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local utils = require "cfg.utils"
local messages = require "cfg.messages"
local broadcast = require "ludobits.m.broadcast"
local icmp = require "ecs.features.input_feature.components"
local gocmp = require "ecs.features.gameobject_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.FigureRotator)
    :include(gocmp.GameobjectId)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        
        local jiggle = false

        if evolved.has(cmp.PlacingFigure, cmp.PlacingFigure) then
            if not evolved.has(entity, cmp.FigureCursorTarget) then
                jiggle = true
            end
        end

        if jiggle ~= evolved.has(entity, cmp.FigureRotatorJiggle) then
            local id = evolved.get(entity, gocmp.GameobjectId)
            broadcast.send(messages.SET_ROTATOR_JIGGLE, { state = jiggle, id = id })
        end

        if jiggle then
            evolved.set(entity, cmp.FigureRotatorJiggle, true)
        else
            evolved.remove(entity, cmp.FigureRotatorJiggle)
        end
    end
end

return {
    name = "jiggle_rotator_system",
    filter = filter:execute(update):build(),
}