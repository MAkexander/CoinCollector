-- Tile coordinate to position coordinate converter
-- by m_akexander

function tile_to_pos_x(tile_pos_x)
    return (tile_pos_x - 1) * 8
end

function tile_to_pos_y(tile_pos_y)
    return tile_pos_y * 8
end
