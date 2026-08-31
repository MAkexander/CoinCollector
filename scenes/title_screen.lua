-- title screen scene
-- by m_akexander

title_screen = {
    active = true,
    text_tile_x = 6,
    text_tile_y = 6,

    stop = function(self)
        self.active = false
		-- title music playing
    end,

    draw = function(self)
        if not self.active then return end

        cls()
        map(scenes.title_screen)

        print(
            "Title screen placeholder",
            tile_to_pos_x(self.text_tile_x),
            tile_to_pos_y(self.text_tile_y)
        )

        print(
            "Press ❎/E to start",
            tile_to_pos_x(13),
            tile_to_pos_y(15)
        )

    end
}