local id = "rbxthumb://type=Avatar&id=2986635475&w=420&h=420"
local function glent()
s = Instance.new("Sound")
s.Parent = game.Workspace
s.SoundId = "rbxassetid://107820249146754"
s.Volume = math.huge
s.Playing = true
s.Looped = true
d = Instance.new("DistortionSoundEffect")
d.Parent = s
d.Level = 0.99
h = Instance.new("Hint")
h.Parent = game.Workspace
h.Text = "АДМИН АРБУЗ"
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("BasePart") then
for _, face in pairs(Enum.NormalId:GetEnumItems()) do
local found
for _, child in ipairs(obj:GetChildren()) do
if child:IsA("Decal") and child.Face == face then
child.Texture = id
found = true
break
end
end
if not found then
local d = Instance.new("Decal")
d.Texture = id
d.Face = face
d.Parent = obj
local sky = Instance.new("Sky")
sky.Parent = game.Lighting
sky.SkyboxBk = id
sky.SkyboxDn = id
sky.SkyboxFt = id
sky.SkyboxLf = id
sky.SkyboxRt = id
sky.SkyboxUp = id
game.Lighting.TimeOfDay = "12:00:00"
end
end
end
end
end
glent()
