local evolved = require "lib.evolved"
local cmp = require "ecs.features.gameobject_feature.components"

local filter = evolved
    .builder()
    :include(cmp.GameobjectCreate)

local function update(chunk, ety_list, ety_c, dt)
    for i = ety_c, 1, -1 do
        local ety = ety_list[i]
        local create = evolved.get(ety, cmp.GameobjectCreate)
        evolved.remove(ety, cmp.GameobjectCreate)

        local id = factory.create(create.url, create.position, nil, nil, create.scale)
        if create.scale then
            go.set_scale(create.scale, id)
        end

        if create.parent_id then
            go.set_parent(id, create.parent_id, false)
        end
        evolved.set(ety, cmp.GameobjectLink, id)
        evolved.set(ety, cmp.GameobjectSource, create.url)
    end
end

return {
    name = "create_gameobject_system",
    filter = filter:execute(update):build(),
}