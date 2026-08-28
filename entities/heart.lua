-- heart logic
-- by m_akexander

heart = {
    tile_pos_x = 16,
    tile_pos_y = 15,
    alive = true,
    sprite = sprites.ui_heart_alive,

    die = function(self)
        self.alive = false
        sfx(sounds.heart_died)
    end,

    draw = function(self)
        if self.alive then
            local pos_x = tile_to_pos_x(self.tile_pos_x)
            local pos_y = tile_to_pos_y(self.tile_pos_y)
            spr(self.sprite, pos_x, pos_y)
        end
    end,

    debug = function(self, notes)
        local debug_info = "---\nHeart Data "
        if notes then
            debug_info ..= "(".. notes ..")"
        end 
        debug_info ..= ":\n"

        local alive = ""
        if self.alive then
            alive = "true"
        else
            alive = "false"
        end
        
        debug_info ..= "\t- tile_pos_x: ".. self.tile_pos_x .."\n"
        debug_info ..= "\t- pos_x: ".. tile_to_pos_x(self.tile_pos_x) .."\n"
        debug_info ..= "\t- tile_pos_y: ".. self.tile_pos_y .."\n"
        debug_info ..= "\t- pos_y: ".. tile_to_pos_y(self.tile_pos_y) .."\n"
        debug_info ..= "\t- alive: ".. alive .."\n"
        debug_info ..= "\t- sprite: ".. self.sprite .."\n"
        debug_info ..= "---"

        printh(
            debug_info,
            "logs/heart",
            true
        )
    end
}
