local SpriteSheet = {}

function SpriteSheet.load()
    SpriteSheet.image = love.graphics.newImage("assets/spritesheet.png")
    local sw, sh = SpriteSheet.image:getDimensions()

    SpriteSheet.bricks = {}
    for i = 1, 4 do
        SpriteSheet.bricks[i] = love.graphics.newQuad((i - 1) * 64, 20, 64, 24, sw, sh)
    end

    SpriteSheet.ball = love.graphics.newQuad(160, 44, 12, 12, sw, sh)
end

return SpriteSheet
