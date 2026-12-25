local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

if Lighting:FindFirstChild("BUFFERSTRINGS") then
    return Lighting.BUFFERSTRINGS
end

local ok, info = pcall(function()
    return ReplicatedStorage.BytenetStorage.Networking.Value
end)
if not ok or type(info) ~= "string" then return nil end

local tbl = {}
local baseNum = info:match('"bytenet_use"%s*:%s*(%d+)')
local grabballNum = info:match('"bytenet_findBall"%s*:%s*(%d+)')
if baseNum then tbl.base = string.char(tonumber(baseNum)) .. string.char(1) end
if grabballNum then tbl.grabball = string.char(tonumber(grabballNum)) end

local folder = Instance.new("Folder")
folder.Name = "BUFFERSTRINGS"
for k, v in tbl do
    local val = Instance.new("StringValue")
    val.Name = k
    val.Value = v
    val.Parent = folder
end
folder.Parent = Lighting
return folder
