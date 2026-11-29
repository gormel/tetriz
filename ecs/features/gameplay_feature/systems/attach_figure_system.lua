local evolved = require "lib.evolved"
local cfg = require "cfg.cfg"
local gocmp = require "ecs.features.gameobject_feature.components"
local cmp = require "ecs.features.gameplay_feature.components"

local filter = evolved.builder()
    :include(cmp.AttachFigure)
    :include(gocmp.GameobjectId)

local function abs(x)
    if x < 0 then
        return -x
    end

    return x
end

local function bounds(points)
    local l = 0
    local r = 0
    local u = 0
    local d = 0

    for _, pos in ipairs(points) do
        if pos.x < l then
            l = pos.x
        end

        if pos.x > r then
            r = pos.x
        end

        if pos.y < u then
            u = pos.y
        end

        if pos.y > d then
            d = pos.y
        end
    end

    return abs(l), abs(u), abs(r), abs(d)
end

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local entity = ety_list[i]
        if evolved.has(entity, cmp.FigureView) then
            local ids = evolved.get(entity, cmp.FigureView)
            for _, id in ipairs(ids) do
                if go.exists(id) then
                    go.delete(id, true)
                end
            end
        end

        local figure = evolved.get(entity, cmp.AttachFigure)
        evolved.set(entity, cmp.FigureCfg, figure.cfg)
        local root_id = evolved.get(entity, gocmp.GameobjectId)

        if go.exists(root_id) then
            local l, u, r, d = bounds(figure.cfg.points)
            local tiles = {}
            for _, pos in ipairs(figure.cfg.points) do
                local tile_size = vmath.vector3(cfg.tile.size.x, cfg.tile.size.y, 0)
                local tile_grid_pos = vmath.vector3(pos.x, pos.y, 0)
                if figure.center then
                    local delta_grid_pos = vmath.vector3((r - l) / 2, (d - u) / 2, 0)
                    tile_grid_pos = tile_grid_pos - delta_grid_pos
                end
                local tile_pos = vmath.mul_per_elem(tile_grid_pos, tile_size)
                local tile = factory.create(figure.factory, tile_pos)
                go.set_parent(tile, root_id, false)
                table.insert(tiles, tile)
            end

            evolved.set(entity, cmp.FigureView, tiles)
        end

        evolved.remove(entity, cmp.AttachFigure)
    end
end

return {
    name = "attach_figure_system",
    filter = filter:execute(update):build(),
}