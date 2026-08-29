-- heart logic
-- by m_akexander

heart = {
    tile_pos_x = 0,
    tile_pos_y = 0,
    alive = true,
    sprite = sprites.ui_heart_alive,

    new = function(self, attribute_table)
        local child = attribute_table or {}
        setmetatable(child, {__index=self})
        return child
    end,

    die = function(self)
        self.alive = false
        sfx(sounds.heart_died)
    end,

    draw = function(self)
        if self.alive then
            spr(
                self.sprite,
                tile_to_pos_x(self.tile_pos_x),
                tile_to_pos_y(self.tile_pos_y)
            )
        end
    end,

    debug = function(self, indentation_level, notes)
        local debug_info = "--- Heart Data "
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
        
        debug_info ..= string_repeat("\t", indentation_level).."\t- tile_pos_x: ".. self.tile_pos_x .."\n"
        debug_info ..= string_repeat("\t", indentation_level).."\t- pos_x: ".. tile_to_pos_x(self.tile_pos_x) .."\n"
        debug_info ..= string_repeat("\t", indentation_level).."\t- tile_pos_y: ".. self.tile_pos_y .."\n"
        debug_info ..= string_repeat("\t", indentation_level).."\t- pos_y: ".. tile_to_pos_y(self.tile_pos_y) .."\n"
        debug_info ..= string_repeat("\t", indentation_level).."\t- alive: ".. alive .."\n"
        debug_info ..= string_repeat("\t", indentation_level).."\t- sprite: ".. self.sprite .."\n"
        debug_info ..= string_repeat("\t", indentation_level).."---\n"

        -- printh(
        --     debug_info,
        --     "logs/heart",
        --     true
        -- )
        return debug_info
    end
}
