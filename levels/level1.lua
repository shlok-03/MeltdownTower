-- Easy-to-edit level file!
-- Each platform uses 'cols' (number of 64px bricks wide) and 'color' (1 to 4).

local Level1 = {
    width = 800,
    height = 1600,
    lavaSpeed = 28, -- Slow, relaxed rising lava speed
    spawn = { x = 388, y = 1500 },
    exitDoor = { x = 368, y = 110, w = 64, h = 50 },
    platforms = {
        -- Bottom floor (spans full width)
        { x = 0,   y = 1550, cols = 13, color = 1 },

        -- Wide, easy-to-reach climbing platforms
        { x = 120, y = 1410, cols = 4,  color = 2 },
        { x = 420, y = 1280, cols = 4,  color = 3 },
        { x = 150, y = 1140, cols = 4,  color = 4 },
        { x = 430, y = 1000, cols = 4,  color = 2 },
        { x = 140, y = 860,  cols = 4,  color = 3 },
        { x = 410, y = 720,  cols = 4,  color = 4 },
        { x = 160, y = 580,  cols = 4,  color = 2 },
        { x = 400, y = 440,  cols = 4,  color = 3 },
        { x = 220, y = 300,  cols = 4,  color = 4 },

        -- Top summit platform holding the Exit Door
        { x = 272, y = 160,  cols = 4,  color = 1 }
    }
}

-- Automatically compute pixel width (w) and height (h) for collision
for _, plat in ipairs(Level1.platforms) do
    plat.w = plat.cols * 64
    plat.h = 24
end

return Level1
