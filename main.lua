local Player = require("SPACE-ROCKS.player")

local player

function love.load()
  love.graphics.setBackgroundColor(0.015, 0.015, 0.035)
  love.graphics.setDefaultFilter("nearest", "nearest")

  player = Player.new()
end

function love.update(dt)
  Player.update(player, dt)
end

function love.draw()
  Player:draw(player)
end
