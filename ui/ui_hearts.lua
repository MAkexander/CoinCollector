-- three ui hearts
-- by m_akexander

ui_hearts = {
    tile_pos_x = 13,
    tile_pos_y = 1,
    hearts = {},
    living_hearts = 0,

    init = function(self)
        self.hearts = {
            heart:new({
                self.tile_pos_x,
                self.tile_pos_y
            }),
            heart:new({
                self.tile_pos_x + 1,
                self.tile_pos_y
            }),
            heart:new({
                self.tile_pos_x + 2,
                self.tile_pos_y
            })
        }
        self.living_hearts = 3
    end,

    draw = function(self)
        for obj in all(self.hearts) do
            obj:draw()
        end
    end,

    take_damage = function(self)
        if self.living_hearts > 0 then
            self.hearts[self.living_hearts]:die()
            self.living_hearts -= 1
        end
    end
}
