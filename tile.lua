Tile = Object:extend()


function Tile:new(x, y)
  self.image = love.graphics.newImage("gfx/tile/tile1.png")
  self.x = x or 0
  self.y = y or 0
end

function Tile:draw()
  love.graphics.draw(self.image, math.floor(self.x), math.floor(self.y))
end

function Tile:update(dt)

end