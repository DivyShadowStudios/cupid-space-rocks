local Player = {}

function Player.new()
  local image = love.graphics.newImage("assets/player.png")

  return {image = image, x = 480, y = 360, angle = -math.pi / 2, vx = 0, vy = 0, acceleration = 280, friction = 0.985, rotationSpeed = 3.5, maxSpeed = 350}
end

function Player.update(self, dt)
  if love.keyboard.isDown("a") then
    self.angle = self.angle - self.rotationSpeed * dt
  end

  if love.keyboard.isDown("d") then
    self.angle = self.angle + self.rotationSpeed * dt
  end

  if love.keyboard.isDown("w") then
    local directionX = math.cos(self.angle)
    local directionY = math.sin(self.angle)

    self.vx = self.vx + directionX * self.acceleration * dt
    self.vy = self.vy + directionY * self.acceleration * dt
  end

  local friction = self.friction ^ (dt * 60)

  self.vx = self.vx * friction
  self.vy = self.vy * friction

  local speed = math.sqrt(self.vx ^ 2 + self.vy ^ 2)

  if speed > self.maxSpeed then
    self.vx = self.vx / speed * self.maxSpeed
    self.vy = self.vy / speed * self.maxSpeed

    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()

    if self.x < 0 then self.x = width end
    if self.x > width then self.x = 0 end

    if self.y < 0 then self.y = height end
    if self.y > height then self.y = 0 end
  end
end

function Player:draw(self)
  love.graphics.draw(self.image, self.x, self.y, self.angle - math.pi / 2, 1, 1, self.image:getWidth() / 2, self.image:getHeight() / 2)
end

return Player
