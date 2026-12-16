local Parallax = require("parallax")

local EndState = {}

function EndState:enter(params)
    self.won = params and params.won or false
    self.time = params and params.time or 0
end

function EndState:draw()
    Parallax.draw(0)

    if self.won then
        love.graphics.setColor(0.3, 1.0, 0.5)
        love.graphics.printf(
            string.format("YOU ESCAPED!\n\nTime: %.1f seconds\n\nPress ENTER to Play Again", self.time),
            0, 210, love.graphics.getWidth(), "center"
        )
    else
        love.graphics.setColor(1.0, 0.35, 0.2)
        love.graphics.printf(
            "CAUGHT BY THE LAVA!\n\nPress ENTER to Try Again",
            0, 220, love.graphics.getWidth(), "center"
        )
    end
end

function EndState:keypressed(key, switchState)
    if key == "return" then
        switchState("game")
    end
end

return EndState
