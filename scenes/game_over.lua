-- game over scene
-- all tile positions are according to the map editor
-- by m_akexander

game_over_scene = {
    anchor_tile_x = 16,
    anchor_tile_y = 16,
    active = false,
    text_tile_x = 18,
    text_tile_y = 3,

    play = function(self)
        self.active = true
		sfx(sounds.game_over, 0)
    end,

    draw = function(self)
        if not self.active then return end

        cls()
        map(16)

        -- replace with art/tiles
        print(
            "game over!",
            tile_to_pos_x(self.text_tile_x),
            tile_to_pos_y(self.text_tile_y)
        )
        -- /

		print(
            "score: "..ui_score.score,
            tile_to_pos_x(self.text_tile_x),
            tile_to_pos_y(self.text_tile_y + 1)
        )

        while true do end -- "stop" program
    end
}
