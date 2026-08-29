-- score text display
-- by m_akexander

ui_score = {
    tile_pos_x = 3,
    tile_pos_y = 1,
    score = 0,

    draw = function(self)
        print(
            ""..self.score,
            tile_to_pos_x(self.tile_pos_x) + 1,
            tile_to_pos_y(self.tile_pos_y) + 2
	    )
    end
}