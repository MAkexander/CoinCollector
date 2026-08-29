-- simple string repeat function
-- source: https://stackoverflow.com/questions/68027739/how-do-i-multiply-a-string-in-lua#comment120237794_68028056

function string_repeat(string, times)
    local result = ""
    while #result < times do
        result ..= string
    end
    return result
end
