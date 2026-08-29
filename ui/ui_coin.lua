-- animated coin score symbol
-- by m_akexander

ui_coin = {
    tile_pos_x = 2,
    tile_pos_y = 1,
    coin = nil,

    init = function(self)
        self.coin = coin:new({})
    end,

    draw = function(self)
        self.coin:draw()
    end
}
