-- animated coin score symbol
-- by m_akexander

ui_coin = {
    tile_pos_x = 2,
    tile_pos_y = 1,
    coin = nil,

    init = function(self)
        self.coin = coin:new({
            pos_x = tile_to_pos_x(self.tile_pos_x),
            pos_y = tile_to_pos_y(self.tile_pos_y)
        })
    end,

    draw = function(self)
        self.coin:draw()
    end
}
