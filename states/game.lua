local SpriteSheet = require("spritesheet")
local Collision = require("collision")
local Camera = require("camera")
local Parallax = require("parallax")
local Player = require("player")
local Level1 = require("levels.level1")

local GameState = {}

function GameState:enter()
    self.level = Level1
    self.player = Player.new(self.level.spawn.x, self.level.spawn.y)
    self.lavaY = self.level.height + 50
    self.time = 0
    Camera.update(self.player, self.level.height)
end

function GameState:update(dt)
    self.time = self.time + dt

    Player.update(self.player, dt, self.level)
    Camera.update(self.player, self.level.height)

    -- Slowly raise the lava
    self.lavaY = self.lavaY - self.level.lavaSpeed * dt

    -- Lose if lava touches player
    if self.player.y + self.player.h >= self.lavaY then
        self.switchState("end", { won = false, time = self.time })
    end

    -- Win if player reaches exit door
    if Collision.overlap(self.player, self.level.exitDoor) then
        self.switchState("end", { won = true, time = self.time })
    end
end

function GameState:draw()
    -- 1. Draw parallax background
    Parallax.draw(Camera.y)

    -- 2. Draw world with camera
    Camera.attach()

    -- Draw Exit Door
    local door = self.level.exitDoor
    love.graphics.setColor(0.2, 0.9, 0.4)
    love.graphics.rectangle("fill", door.x, door.y, door.w, door.h, 6, 6)
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("line", door.x, door.y, door.w, door.h, 6, 6)
    love.graphics.printf("EXIT", door.x, door.y + 18, door.w, "center")

    -- Draw Brick Platforms
    love.graphics.setColor(1, 1, 1)
    for _, plat in ipairs(self.level.platforms) do
        for c = 0, plat.cols - 1 do
            love.graphics.draw(SpriteSheet.image, SpriteSheet.bricks[plat.color], plat.x + c * 64, plat.y)
        end
    end

    -- Draw Player
    Player.draw(self.player)

    -- Draw Rising Lava
    local lavaH = (self.level.height - self.lavaY) + 100
    if lavaH > 0 then
        love.graphics.setColor(0.95, 0.25, 0.1, 0.9)
        love.graphics.rectangle("fill", 0, self.lavaY, self.level.width, lavaH)
    end

    Camera.detach()

    -- 3. Draw HUD text
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(string.format("Time: %.1fs", self.time), 16, 16)
end

function GameState:keypressed(key)
    if key == "space" or key == "up" or key == "w" then
        Player.jump(self.player)
    end
end

return GameState
