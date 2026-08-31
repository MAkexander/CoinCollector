-- title screen scene
-- by m_akexander

title_screen = {
    active = true,
    text_tile_x = 3,
    text_tile_y = 6,

    update = function(self)
        if not self.active then return end

        if btn(inputs.secondary) then
            self.active = false
            game:play()
        end
    end,

    draw = function(self)
        if not self.active then return end

        cls()
        map(scenes.title_screen)

        print(
            "title screen placeholder",
            tile_to_pos_x(self.text_tile_x),
            tile_to_pos_y(self.text_tile_y)
        )

        print(
            "press ❎ / e to start",
            tile_to_pos_x(6),
            tile_to_pos_y(15)
        )

    end
}