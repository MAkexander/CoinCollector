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
                tile_pos_x = self.tile_pos_x,
                tile_pos_y = self.tile_pos_y
            }),
            heart:new({
                tile_pos_x = self.tile_pos_x + 1,
                tile_pos_y = self.tile_pos_y
            }),
            heart:new({
                tile_pos_x = self.tile_pos_x + 2,
                tile_pos_y = self.tile_pos_y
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
    end,

    debug = function(self, notes)
        local debug_info = "---\nUI Hearts Data "
        if notes then
            debug_info ..= "(".. notes ..")"
        end 
        debug_info ..= ":\n"
        
        debug_info ..= "\t- living_hearts: ".. self.living_hearts .."\n"

        debug_info ..= "\t- tile_pos_x: "..self.tile_pos_x.."\n"
        debug_info ..= "\t- tile_pos_y: "..self.tile_pos_y.."\n"
        
        debug_info ..= "\t- hearts: \n"
        
        if not self.hearts then
            debug_info ..= "\t\t- Not ALL hearts initialized.\n"
        end

        if self.hearts[1] then
            debug_info ..= "\t\t- hearts[1]: ".. self.hearts[1]:debug(2) .."\n"
        else
            debug_info ..= "\t\t- hearts[1]: N/A\n\n"
        end
        if self.hearts[2] then
            debug_info ..= "\t\t- hearts[2]: ".. self.hearts[2]:debug(2) .."\n"
        else
            debug_info ..= "\t\t- hearts[2]: N/A\n\n"
        end
        if self.hearts[3] then
            debug_info ..= "\t\t- hearts[3]: ".. self.hearts[3]:debug(2) .."\n"
        else
            debug_info ..= "\t\t- hearts[3]: N/A\n\n"
        end

        debug_info ..= "---"

        printh(
            debug_info,
            "logs/ui_hearts",
            true
        )
    end
}
