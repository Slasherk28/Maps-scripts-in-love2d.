local MapTiles = {}
MapTiles.__index = MapTiles

function MapTiles:load(map_data)
    MapTiles.map = map_data
    MapTiles.tilesets = {}

    for _, tileset in ipairs(map_data.tilesets) do
        -- remove "../" do caminho.
        local image_path = tileset.image:gsub("^%.%./","")
        local image = love.graphics.newImage(image_path)
        MapTiles.tilesets[#MapTiles.tilesets+1] = {
            image = image,
            tilewidth = tileset.tilewidth,
            tileheight = tileset.tileheight,
            columns = tileset.columns,
            firstgid = tileset.firstgid
        }
    end
end

function MapTiles:draw()
    local map = MapTiles.map
    if not map then return end

    for _, layer in ipairs(map.layers) do
        if layer.type == "tilelayer" and layer.visible then
            local tileset = MapTiles.tilesets[1]
            for y = 0, layer.height - 1 do
                for x = 0, layer.width - 1 do
                    local index = y * layer.width + x + 1
                    local gid = layer.data[index]

                    if gid > 0 then
                        local id = gid - tileset.firstgid
                        local tx = (id % tileset.columns) * tileset.tilewidth
                        local ty = math.floor(id / tileset.columns) * tileset.tileheight
                        love.graphics.draw(
                            tileset.image,
                            love.graphics.newQuad(
                                tx,ty,
                                tileset.tilewidth,tileset.tileheight,
                                tileset.image:getDimensions()
                            ),
                            x * map.tilewidth,
                            y * map.tileheight
                        )
                    end
                end
            end
        end
    end
end

return MapTiles