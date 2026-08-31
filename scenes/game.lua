-- main game mechanics
-- by m_akexander

function coin_missed()
	if ui_hearts.living_hearts > 0 then
		ui_hearts:take_damage()
	end

	if ui_hearts.living_hearts < 1 then 
        game.active = false
		game_over:play()
	end
end

game = {
    active = false,

    play = function(self)
        self.active = true
        -- play music
        
        ui_hearts:init()
        ui_coin:init()
        falling_coin = coin:new()
        falling_coin:reset()
    end,

    update = function(self)
        if not self.active then return end

        bucket:update()

        -- pre_reset_behavior = coin_missed
        falling_coin:update(coin_missed)

        if bucket:collides_with(falling_coin.pos_x, falling_coin.pos_y) then
            falling_coin:collected()
            ui_score.score += 1
        end
    end,

    draw = function(self)
        if not self.active then return end

        cls()
        map(scenes.game)

        falling_coin:draw()
        bucket:draw()

        ui_hearts:draw()
        ui_coin:draw()
        ui_score:draw()
    end
}

