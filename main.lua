local SpriteSheet = require("spritesheet")
local StartState = require("states.start")
local GameState = require("states.game")
local EndState = require("states.gameover")

local states = {
    start = StartState,
    game = GameState,
    ["end"] = EndState
}

local currentState

local function switchState(name, params)
    currentState = states[name]
    if currentState.enter then
        currentState.switchState = switchState
        currentState:enter(params)
    end
end

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    SpriteSheet.load()
    switchState("start")
end

function love.update(dt)
    dt = math.min(dt, 0.05)
    if currentState.update then
        currentState:update(dt)
    end
end

function love.draw()
    if currentState.draw then
        currentState:draw()
    end
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
    if currentState.keypressed then
        currentState:keypressed(key, switchState)
    end
end
