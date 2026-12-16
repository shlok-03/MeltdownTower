local Camera = {
    x = 0,
    y = 0
}

function Camera.update(target, levelHeight)
    local screenH = love.graphics.getHeight()

    -- Follow the player vertically
    local targetY = target.y - screenH * 0.6

    -- Clamp camera so it never shows outside the top or bottom of the level
    Camera.y = math.max(0, math.min(levelHeight - screenH, targetY))
end

function Camera.attach()
    love.graphics.push()
    love.graphics.translate(0, -math.floor(Camera.y))
end

function Camera.detach()
    love.graphics.pop()
end

return Camera
