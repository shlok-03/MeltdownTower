local Parallax = require("parallax")

local StartState = {}

function StartState:enter()
    self.scroll = 0
end

function StartState:update(dt)
    self.scroll = self.scroll + 40 * dt
end

function StartState:draw()
    Parallax.draw(self.scroll)

    love.graphics.setColor(1, 0.5, 0.2)
    love.graphics.printf("MELTDOWN TOWER", 0, 170, love.graphics.getWidth(), "center")

    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(
        "Climb to the green EXIT door at the top before the lava reaches you!\n\nMove: A / D or Left / Right   |   Jump: W / Up / Space\n\nPress ENTER to Start",
        0, 235, love.graphics.getWidth(), "center"
    )
end

function StartState:keypressed(key, switchState)
    if key == "return" then
        switchState("game")
    end
end

return StartState
