local url = links[game.PlaceId]
if not url then return end

local ok, content = pcall(game.HttpGet, game, url)
if not ok or not content or content == "" then return end

assert(loadstring(content))()
