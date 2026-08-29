-- coin logic
-- by m_akexander

coin = {
    pos_x = 0,
    pos_y = 0,
    sprite = sprites.coin_front,
    frame = 0, -- for animations
    inverted = false,

    new = function(self, attributes_table)
        local child = attributes_table or {}
        setmetatable(child, {__index=self})
        return child
    end,

    update = function(self, pre_reset_behavior)
        self.pos_y += 1

        if self.pos_y > 128 then
            pre_reset_behavior()
            self:reset()
        end
    end,

    draw = function (self)
        self:animate()
        spr(
            self.sprite + self.frame,
            self.pos_x,
            self.pos_y,
            1,
            1,
            self.inverted
        )
    end,

    animate = function(self)
        -- 4 frame animation
        -- order: 0, 1, 2, -1, ...
        self.frame = flr(time()*8 % 4)
        self.inverted = false

        if self.frame == 3 then
            self.frame = 1
            self.inverted = true
        end
    end,

    collected = function(self)
        self:reset()
        sfx(sounds.coin_collected, 0)
    end,

    reset = function(self)
        -- random(0, 128 - sprite_width)
        self.pos_x = rnd(120)
        self.pos_y = -8
        self.frame = 0
    end,

    debug = function(self, notes)
        local debug_info = "---\nCoin Data "
        if notes then
            debug_info ..= "(".. notes ..")"
        end
        debug_info ..= ":\n"
        
        debug_info ..= "\t- pos_x: ".. self.pos_x .."\n"
        debug_info ..= "\t- pos_y: ".. self.pos_y .."\n"
        debug_info ..= "\t- sprite: ".. self.sprite .."\n"
        debug_info ..= "\t- frame: ".. self.frame .."\n"
        debug_info ..= "---"

        printh(
            debug_info,
            "logs/coin",
            true
        )
    end
}
