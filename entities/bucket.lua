-- player controlled bucket logic
-- by m_akexander

bucket = {
    pos_x = 63,
    pos_y = 116,

    update = function(self)
        if btn(inputs.right) and self.pos_x < 120 then
		    self.pos_x += 1
	    end

        if btn(inputs.left) and self.pos_x > 0 then
		    self.pos_x -= 1
	    end
    end,

    draw = function(self)
        spr(sprites.bucket, self.pos_x, self.pos_y)
    end,

    collides_with = function(self, pos_x, pos_y)
        return abs(pos_x - self.pos_x) < 4 and abs(pos_y - self.pos_y) < 4
    end
}
