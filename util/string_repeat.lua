-- simple string repeat function
-- by m_akexander

function string_repeat(string, times)
    local result = ""
    while #result < times do
        result ..= string
    end
    return result
end
