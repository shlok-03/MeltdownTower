local SpriteSheet = require("spritesheet")
local Collision = require("collision")

local Player = {}

function Player.new(x, y)
    return {
        x = x,
        y = y,
        w = 24,
        h = 24,
        vx = 0,
        vy = 0,
        speed = 320,
        jumpForce = -700, -- Strong, easy jump
        gravity = 1350,
        onGround = false
    }
end

function Player.update(p, dt, level)
    -- 1. Left / Right movement
    local move = 0
    if love.keyboard.isDown("left", "a") then move = move - 1 end
    if love.keyboard.isDown("right", "d") then move = move + 1 end
    p.vx = move * p.speed

    p.x = p.x + p.vx * dt
    p.x = math.max(0, math.min(level.width - p.w, p.x))

    -- Check horizontal wall bumps
    for _, plat in ipairs(level.platforms) do
        if Collision.overlap(p, plat) then
            if p.vx > 0 then
                p.x = plat.x - p.w
            elseif p.vx < 0 then
                p.x = plat.x + plat.w
            end
        end
    end

    -- 2. Gravity & Vertical movement
    p.vy = p.vy + p.gravity * dt
    p.y = p.y + p.vy * dt
    p.onGround = false

    -- Check landing on top or hitting head on bottom of platforms
    for _, plat in ipairs(level.platforms) do
        if Collision.overlap(p, plat) then
            if p.vy > 0 then
                p.y = plat.y - p.h
                p.vy = 0
                p.onGround = true
            elseif p.vy < 0 then
                p.y = plat.y + plat.h
                p.vy = 0
            end
        end
    end
end

function Player.jump(p)
    if p.onGround then
        p.vy = p.jumpForce
        p.onGround = false
    end
end

function Player.draw(p)
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(SpriteSheet.image, SpriteSheet.ball, p.x, p.y, 0, 2, 2)
end

return Player
