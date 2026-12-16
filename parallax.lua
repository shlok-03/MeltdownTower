local Parallax = {}

function Parallax.draw(camY)
    local screenW = love.graphics.getWidth()
    local screenH = love.graphics.getHeight()

    -- Dark blue arcade background
    love.graphics.setColor(0.06, 0.06, 0.18)
    love.graphics.rectangle("fill", 0, 0, screenW, screenH)

    -- Slow distant layer (moves at 20% of camera speed)
    love.graphics.setColor(0.12, 0.12, 0.30)
    local slowOffset = (camY * 0.2) % 150
    for y = -150, screenH + 150, 150 do
        love.graphics.rectangle("fill", 80, y - slowOffset, 50, 80)
        love.graphics.rectangle("fill", screenW - 130, y - slowOffset + 60, 50, 80)
    end

    -- Faster midground layer (moves at 50% of camera speed)
    love.graphics.setColor(0.18, 0.16, 0.42)
    local fastOffset = (camY * 0.5) % 100
    for y = -100, screenH + 100, 100 do
        love.graphics.rectangle("fill", 0, y - fastOffset, screenW, 6)
    end

    love.graphics.setColor(1, 1, 1)
end

return Parallax
