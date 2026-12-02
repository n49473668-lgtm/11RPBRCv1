-- RPBRCv1 loader. Replace the two placeholders before pushing.
-- Repo layout: loader.lua + RPBRCv1.lua on the default branch (main).
local BASE = "https://raw.githubusercontent.com/n49473668-lgtm/11RPBRCv1/refs/heads/main/"
local ok, src = pcall(function()
    return game:HttpGet(BASE .. "RPBRCv1.lua", true)
end)
if not ok or type(src) ~= "string" then
    warn("RPBRCv1: loader could not download RPBRCv1.lua; check the repository URL/branch.")
    return
end
loadstring(src)()
