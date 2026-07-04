Object = require "lib/classic"
require ("tile")

--constants
camspeed = 250.0
scale = 0.04 
mapsize = 300
thresh = 0.5

tiles = {}
time = 0.0
function love.load()

    love.graphics.setDefaultFilter( 'nearest', 'nearest', 1 )
    love.window.setMode( 320*4, 180*4, flags )

    for i=1,mapsize do
        for j=1,mapsize do
            local noise_value = love.math.noise(i*scale,j*scale)
            if noise_value <= thresh then
                table.insert(tiles,Tile(i*16,j*16))
            end
        end
    end
end

function love.draw()
    love.graphics.scale(2)
    for i in ipairs(tiles) do
        if tiles[i].x >= -16 and tiles[i].x < 320 then
            if tiles[i].y >= -16 and tiles[i].y < 180 then
                tiles[i]:draw()
            end
        end
    end
   
    love.graphics.print(love.timer.getFPS(),0,0)
    
end

function love.update(dt)
    if love.keyboard.isDown('a') then
        for i in ipairs(tiles) do
        tiles[i].x = tiles[i].x + dt * camspeed
        end
    end
    if love.keyboard.isDown('d') then
        for i in ipairs(tiles) do
        tiles[i].x = tiles[i].x - dt * camspeed
        end
    end
    if love.keyboard.isDown('s') then
        for i in ipairs(tiles) do
        tiles[i].y = tiles[i].y - dt * camspeed
        end
    end
    if love.keyboard.isDown('w') then
        for i in ipairs(tiles) do
        tiles[i].y = tiles[i].y + dt * camspeed
        end
    end
end