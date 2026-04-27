local MapCollisions = {}
MapCollisions.__index = MapCollisions
local Collider = require("Nodes.Collider")

function MapCollisions:load(map, world)
    -- Limpa colisões anteriores.
    world.floor.solids = {}
    for _, layer in ipairs(map.layers) do
        if layer.type == "objectgroup" and layer.name == "floor_collision" then
            for _, obj in ipairs(layer.objects) do
                local c = Collider:new(
                    obj.x + obj.width/2,
                    obj.y + obj.height/2,
                    obj.width, obj.height,0,0
                )
                table.insert(world.floor.solids, c)
            end
        end
    end
end

function MapCollisions:draw(world)
    love.graphics.setColor(1,0,0,0.5)
    for _, solid in ipairs(world.floor.solids) do
        love.graphics.rectangle(
            "fill",
            solid.x - solid.w/2,
            solid.y - solid.h/2,
            solid.w, solid.h
        )
    end
    love.graphics.setColor(1,1,1)
end
return MapCollisions