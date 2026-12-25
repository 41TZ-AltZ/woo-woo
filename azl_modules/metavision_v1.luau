local plr = game.Players.LocalPlayer

local char = plr.Character

local hum = char.Humanoid

local root = char.HumanoidRootPart

local wk = game.Workspace




local done = false

if plr.PlayerGui:FindFirstChild("mata voso") then

	done = true

end

if done == false then

	game.TweenService:Create(game.Workspace.CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {FieldOfView = 100}):Play()

	local stopped = false

	local slowed = false

	local optimized = false

	local screenGui = Instance.new("ScreenGui")

	screenGui.ResetOnSpawn = false

	screenGui.Parent = plr.PlayerGui

	screenGui.Name = "mata voso"

	local function piece()

		local puzzle = Instance.new("ImageLabel")

		puzzle.BackgroundTransparency = 1

		puzzle.Image = "rbxassetid://114540148256023"

		puzzle.Size = UDim2.new(0.13, 0,0.28, 0)

		local aspect = Instance.new("UIAspectRatioConstraint")

		aspect.Parent = puzzle

		local text = Instance.new("TextLabel")

		text.Position = UDim2.new(0.088, 0,0.4, 0)

		text.Size = UDim2.new(0.576, 0,0.473, 0)

		text.TextScaled = true

		text.BackgroundTransparency = 1

		text.TextColor3 = Color3.fromRGB(255, 255, 255)

		text.Parent = puzzle

		puzzle.Parent = screenGui

		return puzzle

	end

	local piece1 = piece()

	piece1.Position = UDim2.new(0.564, 0,0.303, 0)

	piece1.TextLabel.Text = "AZURE LATCH"

	piece1.TextLabel.Size = UDim2.new(0.576, 0,0.473, 0)

	piece1.TextLabel.Position = UDim2.new(0.088, 0,0.4, 0)

	local piece2 = piece()

	piece2.Position = UDim2.new(0.314, 0,0.303, 0)

	piece2.TextLabel.Text = "EXPLOITING"

	piece2.TextLabel.Size = UDim2.new(0.624, 0,0.537, 0)

	piece2.TextLabel.Position = UDim2.new(0.068, 0,0.366, 0)

	task.wait(0.5)

	game.TweenService:Create(piece1, TweenInfo.new(0.7), {Position = UDim2.new(0.505, 0,0.387, 0)}):Play()

	game.TweenService:Create(piece2, TweenInfo.new(0.7), {Position = UDim2.new(0.386, 0,0.387, 0)}):Play()

	task.wait(0.5)

	game.TweenService:Create(piece1, TweenInfo.new(0.2), {Rotation = -5}):Play()

	game.TweenService:Create(piece2, TweenInfo.new(0.2), {Rotation = 5}):Play()

	task.wait(0.35)

	game.TweenService:Create(piece1, TweenInfo.new(0.15), {Position = UDim2.new(0.491, 0,0.387, 0)}):Play()

	game.TweenService:Create(piece2, TweenInfo.new(0.15), {Position = UDim2.new(0.4, 0,0.387, 0)}):Play()

	game.TweenService:Create(piece1, TweenInfo.new(0.1), {Rotation = 0}):Play()

	game.TweenService:Create(piece2, TweenInfo.new(0.1), {Rotation = 0}):Play()

	task.wait(0.1)

	local sfx = Instance.new("Sound")

	sfx.SoundId = "rbxassetid://119332409093320"

	sfx.Parent = game.SoundService

	sfx.TimePosition = 0.1

	sfx:Play()

	game.Debris:AddItem(sfx,2)

	task.spawn(function()

		task.wait(0.4)

		game.TweenService:Create(piece1, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()

		game.TweenService:Create(piece2, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()

		game.Debris:AddItem(piece1, 0.2)

		game.Debris:AddItem(piece2, 0.2)

	end)

	local startSFX = Instance.new("Sound")

	startSFX.Parent = char.Head

	startSFX.SoundId = "rbxassetid://95790752703314"

	startSFX.Volume = 3

	startSFX:Play()

	game.Debris:AddItem(startSFX, 8)

	local theme = Instance.new("Sound")

	theme.SoundId = "rbxassetid://138139297268843"

	theme.Parent = game.SoundService

	theme.Looped = true

	theme.Volume = 0.7

	theme:Play()

	local aura = Instance.new("PointLight")

	aura.Color = Color3.fromRGB(0, 4, 255)

	aura.Parent = root

	--SUPER LONG PARTICLE

	task.spawn(function()

		while true do

			if game.Workspace.Terrain:FindFirstChild("Ball") then

				local balll = game.Workspace.Terrain:FindFirstChild("Ball")

				if not balll:FindFirstChild("EMTAPARTICLESS") then

					if optimized == false then

						local particleAtt = Instance.new("Attachment")

						particleAtt.Name = "EMTAPARTICLESS"

						particleAtt.Parent = balll

						local BillboardGui0 = Instance.new("BillboardGui")

						local ImageLabel1 = Instance.new("ImageLabel")

						BillboardGui0.Parent = particleAtt

						BillboardGui0.LightInfluence = 1

						BillboardGui0.Size = UDim2.new(0, 50, 0, 50)

						BillboardGui0.Active = true

						BillboardGui0.ClipsDescendants = true

						BillboardGui0.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

						BillboardGui0.StudsOffset = Vector3.new(0, 4, 0)

						BillboardGui0.LightInfluence = 0

						ImageLabel1.Parent = BillboardGui0

						ImageLabel1.Size = UDim2.new(1, 0, 1, 0)

						ImageLabel1.BackgroundColor = BrickColor.new("Institutional white")

						ImageLabel1.BackgroundColor3 = Color3.new(1, 1, 1)

						ImageLabel1.BackgroundTransparency = 1

						ImageLabel1.BorderColor = BrickColor.new("Really black")

						ImageLabel1.BorderColor3 = Color3.new(0, 0, 0)

						ImageLabel1.BorderSizePixel = 0

						ImageLabel1.Image = "rbxassetid://11552476728"

						local ParticleEmitter0 = Instance.new("ParticleEmitter")

						local ParticleEmitter1 = Instance.new("ParticleEmitter")

						local ParticleEmitter2 = Instance.new("ParticleEmitter")

						local ParticleEmitter3 = Instance.new("ParticleEmitter")

						local ParticleEmitter4 = Instance.new("ParticleEmitter")

						ParticleEmitter0.Name = "Numbers"

						ParticleEmitter0.Parent = particleAtt

						ParticleEmitter0.Speed = NumberRange.new(1.5, 2.5)

						ParticleEmitter0.Color = ColorSequence.new(Color3.new(0.313726, 0.529412, 1),Color3.new(0.313726, 0.529412, 1))

						ParticleEmitter0.Texture = "rbxassetid://14344866477"

						ParticleEmitter0.Transparency = NumberSequence.new(0.6499999761581421,0.6499999761581421)

						ParticleEmitter0.ZOffset = -1

						ParticleEmitter0.Size = NumberSequence.new(1,0)

						ParticleEmitter0.Brightness = 5

						ParticleEmitter0.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4

						ParticleEmitter0.FlipbookFramerate = NumberRange.new(5)

						ParticleEmitter0.FlipbookMode = Enum.ParticleFlipbookMode.Random

						ParticleEmitter0.FlipbookStartRandom = true

						ParticleEmitter0.EmissionDirection = Enum.NormalId.Front

						ParticleEmitter0.Lifetime = NumberRange.new(1, 1)

						ParticleEmitter0.LockedToPart = true

						ParticleEmitter0.Rate = 55

						ParticleEmitter0.SpreadAngle = Vector2.new(360, 360)

						ParticleEmitter0.VelocitySpread = 360

						ParticleEmitter1.Name = "Misc"

						ParticleEmitter1.Parent = particleAtt

						ParticleEmitter1.Speed = NumberRange.new(0.05000000074505806, 0.05000000074505806)

						ParticleEmitter1.Rotation = NumberRange.new(-360, 360)

						ParticleEmitter1.Color = ColorSequence.new(Color3.new(0.313726, 0.529412, 1),Color3.new(0.313726, 0.529412, 1))

						ParticleEmitter1.Texture = "rbxassetid://14184578409"

						ParticleEmitter1.Transparency = NumberSequence.new(0.6000000238418579,1)

						ParticleEmitter1.Size = NumberSequence.new(0,2.249999523162842)

						ParticleEmitter1.Brightness = 15

						ParticleEmitter1.EmissionDirection = Enum.NormalId.Front

						ParticleEmitter1.Lifetime = NumberRange.new(1, 1)

						ParticleEmitter1.LockedToPart = true

						ParticleEmitter1.Rate = 25

						ParticleEmitter2.Name = "Triangles"

						ParticleEmitter2.Parent = particleAtt

						ParticleEmitter2.Speed = NumberRange.new(3, 3.5)

						ParticleEmitter2.Rotation = NumberRange.new(-360, 360)

						ParticleEmitter2.Color = ColorSequence.new(Color3.new(0.313726, 0.529412, 1),Color3.new(0.313726, 0.529412, 1))

						ParticleEmitter2.Texture = "rbxassetid://5561954395"

						ParticleEmitter2.ZOffset = -2

						ParticleEmitter2.Size = NumberSequence.new(0.125,0)

						ParticleEmitter2.Brightness = 5

						ParticleEmitter2.Drag = 1

						ParticleEmitter2.EmissionDirection = Enum.NormalId.Front

						ParticleEmitter2.Lifetime = NumberRange.new(1, 1)

						ParticleEmitter2.LockedToPart = true

						ParticleEmitter2.Rate = 25

						ParticleEmitter2.SpreadAngle = Vector2.new(360, 360)

						ParticleEmitter2.VelocitySpread = 360

						ParticleEmitter3.Name = "Specs"

						ParticleEmitter3.Parent = particleAtt

						ParticleEmitter3.Speed = NumberRange.new(3.5, 4)

						ParticleEmitter3.Color = ColorSequence.new(Color3.new(0.313726, 0.529412, 1),Color3.new(0.313726, 0.529412, 1))

						ParticleEmitter3.Texture = "rbxassetid://11720622495"

						ParticleEmitter3.ZOffset = -1

						ParticleEmitter3.Size = NumberSequence.new(0.25,0)

						ParticleEmitter3.Brightness = 5

						ParticleEmitter3.Drag = 2

						ParticleEmitter3.EmissionDirection = Enum.NormalId.Front

						ParticleEmitter3.Lifetime = NumberRange.new(1, 1)

						ParticleEmitter3.LockedToPart = true

						ParticleEmitter3.Rate = 35

						ParticleEmitter3.RotSpeed = NumberRange.new(-255, 255)

						ParticleEmitter3.SpreadAngle = Vector2.new(360, 360)

						ParticleEmitter3.VelocitySpread = 360

						ParticleEmitter4.Name = "Outer"

						ParticleEmitter4.Parent = particleAtt

						ParticleEmitter4.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)

						ParticleEmitter4.Color = ColorSequence.new(Color3.new(0.313726, 0.529412, 1),Color3.new(0.313726, 0.529412, 1))

						ParticleEmitter4.Texture = "rbxassetid://14761291468"

						ParticleEmitter4.Size = NumberSequence.new(0,2,2,0)

						ParticleEmitter4.Brightness = 5

						ParticleEmitter4.EmissionDirection = Enum.NormalId.Front

						ParticleEmitter4.Lifetime = NumberRange.new(3, 3)

						ParticleEmitter4.LockedToPart = true

						ParticleEmitter4.Rate = 2

						ParticleEmitter4.RotSpeed = NumberRange.new(155, 155)

					end

				else

					local image = balll.EMTAPARTICLESS.BillboardGui.ImageLabel

					if (root.Position - balll.Position).Magnitude < 56 then

						image.ImageColor3 = Color3.fromRGB(4, 255, 0)

					else

						image.ImageColor3 = Color3.fromRGB(255, 255, 255)

					end

				end

			end

			task.wait()

			if stopped == true then

				break

			end

		end

	end)

	---

	local floor = Instance.new("Part")

	floor.Anchored = true

	floor.CanCollide = false

	floor.Size = Vector3.new(635.664, 0.001, 866.388)

	floor.Position = Vector3.new(-537.206, 0.04, 1273.884)

	floor.Transparency = 1

	local texture = Instance.new("Texture")

	if game.PlaceId ~= 85946466968831 then

		texture.Texture = "rbxassetid://101190317568501"

		texture.Transparency = 0.7

		texture.Color3 = Color3.fromRGB(92, 80, 255)

		texture.StudsPerTileU = 40

		texture.StudsPerTileV = 40

		texture.Face = "Top"

		texture.Parent = floor

	end

	floor.Parent = wk

	local particle = Instance.new("ParticleEmitter")

	particle.Texture = "rbxassetid://114540148256023"

	particle.Transparency = NumberSequence.new(0.5)

	particle.Rotation = NumberRange.new(-360,360)

	particle.RotSpeed = NumberRange.new(-60,60)

	particle.Rate = 40

	particle.Parent = floor

	local att = Instance.new("Atmosphere")

	att.Name = "theNewMeta"

	att.Color = Color3.fromRGB(0, 0, 0)

	att.Offset = 1

	att.Density = 0.407

	att.Glare = 0

	att.Haze = 5

	att.Parent = game.Lighting

	local attachment1 = Instance.new("Attachment")

	attachment1.Parent = char.HumanoidRootPart

	attachment1.Position = Vector3.new(0, 0.218, 0)

	local attachment2 = Instance.new("Attachment")

	attachment2.Parent = char.HumanoidRootPart

	attachment2.Position = Vector3.new(0, 0.218, -1000)

	local beam = Instance.new("Beam")

	beam.Parent = char.HumanoidRootPart

	beam.Texture = "rbxassetid://7151778302"

	beam.TextureMode = Enum.TextureMode.Wrap

	beam.TextureSpeed = 1

	beam.TextureLength = 100

	beam.Transparency = NumberSequence.new(0)

	beam.Width0 = 2

	beam.Width1 = 50

	beam.Segments = 10

	beam.FaceCamera = true

	beam.Attachment0 = attachment1

	beam.Attachment1 = attachment2

	beam.Enabled = false

	task.spawn(function()

		local ReplicatedStorage = game:GetService("ReplicatedStorage")

		local Debris = game:GetService("Debris")

		local Players = game:GetService("Players")

		local predics = Instance.new("Folder")

		predics.Name = "EMTAPREDICS"

		predics.Parent = game.workspace

		local hum = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

		local gravity = -196.2 -- Standard Roblox gravity in studs per second squared

		local function drawPrediction()

			local CFBall = workspace.Terrain:FindFirstChild("Ball")

			local velocityValue = ReplicatedStorage:FindFirstChild("CFBall") and ReplicatedStorage.CFBall:FindFirstChild("velocity")

			local speedValue = ReplicatedStorage:FindFirstChild("CFBall") and ReplicatedStorage.CFBall:FindFirstChild("speed")

			if CFBall and velocityValue and speedValue and CFBall:IsA("BasePart") then

				local startPos = CFBall.Position

				local velocity = velocityValue.Value -- The velocity direction vector

				local speed = speedValue.Value -- The speed scalar (magnitude)

				-- Calculate the final velocity using both the direction (velocity) and the speed

				local finalVelocity = velocity * speed

				-- Initialize the prediction

				local points = {}

				local stepSize = 0.1  -- Time step (0.1s)

				local maxTime = 2  -- Max prediction time (2 seconds)

				-- Loop through prediction steps and apply gravity

				for t = 0, maxTime, stepSize do

					-- Calculate position for this time step

					local x = startPos.X + finalVelocity.X * t

					local y = startPos.Y + finalVelocity.Y * t + 0.5 * gravity * t^2  -- Gravity effect on vertical movement

					local z = startPos.Z + finalVelocity.Z * t

					-- Store calculated position

					table.insert(points, Vector3.new(x, y, z))

				end

				-- Create the line between prediction points

				for i = 1, #points - 1 do

					local line = Instance.new("Part")

					line.Anchored = true

					line.CanCollide = false

					line.Material = Enum.Material.Neon

					line.Color = Color3.fromRGB(255, 255, 255)

					line.Size = Vector3.new(0.1, 0.1, (points[i+1] - points[i]).Magnitude)

					line.CFrame = CFrame.new(points[i], points[i+1]) * CFrame.new(0, 0, -line.Size.Z / 2)

					line.Parent = predics

					-- Clean up the line after a short period

					Debris:AddItem(line, 0.1)

				end

			end

		end

		-- Loop every 0.1 seconds to update the prediction

		while hum and hum.Parent do

			if hum.Health > 0 then

				drawPrediction()

			else

				predics:Destroy()

				break

			end

			if stopped == true then

				predics:Destroy()

				break

			end

			if optimized == true then

				predics:Destroy()

				break

			end

			task.wait(0.1)

		end

	end)

	local con = game:GetService("RunService").RenderStepped:Connect(function()

		if slowed == false and char.Humanoid.WalkSpeed == 40 then

			char.Humanoid.WalkSpeed = 48

		end

		game.TweenService:Create(game.Workspace.CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {FieldOfView = 100}):Play()

		local ball = workspace.Terrain:FindFirstChild("Ball")

		if ball then

			if not ball:FindFirstChild("EMTATRAIL") then

				local ballAtt1 = Instance.new("Attachment")

				ballAtt1.Parent = ball

				ballAtt1.Position = Vector3.new(0, 0, 0.176)

				local ballAtt2 = Instance.new("Attachment")

				ballAtt2.Parent = ball

				ballAtt2.Position = Vector3.new(0, 0, -0.176)

				local trail = Instance.new("Trail")

				trail.Color = ColorSequence.new(Color3.fromRGB(0, 157, 255))

				trail.WidthScale = NumberSequence.new({

					NumberSequenceKeypoint.new(0, 1),

					NumberSequenceKeypoint.new(0.7, 1),

					NumberSequenceKeypoint.new(1, 0)

				})

				trail.Name = "EMTATRAIL"

				trail.Attachment0 = ballAtt1

				trail.Attachment1 = ballAtt2

				trail.Lifetime = 5

				trail.FaceCamera = true

				trail.Transparency = NumberSequence.new(0)

				trail.Parent = ball

			end

		end

	end)

	task.spawn(function()

		while floor do

			local character = plr.Character

			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

			local football = workspace.Terrain:FindFirstChild("Ball")

			if humanoidRootPart and football then

				beam.Parent = character.HumanoidRootPart

				beam.Enabled = false

				attachment1.Parent = character.HumanoidRootPart

				attachment2.Parent = character.HumanoidRootPart

			end

			for _, otherPlayer in pairs(game.Players:GetPlayers()) do

				local otherCharacter = otherPlayer.Character

				local otherFootball = otherCharacter and otherCharacter:FindFirstChild("Ball")

				local otherHumanoidRootPart = otherCharacter and otherCharacter:FindFirstChild("HumanoidRootPart")

				if otherFootball and otherHumanoidRootPart and humanoidRootPart then

					attachment1.Parent = otherCharacter.HumanoidRootPart

					attachment2.Parent = otherCharacter.HumanoidRootPart

					beam.Parent = character.HumanoidRootPart

					beam.Enabled = true

				end

			end

			task.wait()

		end

	end)

	for _, v in pairs (game.Workspace.characters:GetChildren()) do

		if v.state.team.Value ~= "" then

			if v.Name ~= plr.Name then

				local highlight = Instance.new("Highlight")

				highlight.Name = "EMTA"

				highlight.Adornee = v

				highlight.FillColor = Color3.fromRGB(55, 68, 255)

				highlight.OutlineTransparency = 1

				highlight.FillTransparency = 0.3

				highlight.Parent = v

				local thatPlr = game.Players:FindFirstChild(v.Name)

				local BillboardGui0 = Instance.new("BillboardGui")

				local TextLabel1 = Instance.new("TextLabel")

				local TextLabel2 = Instance.new("TextLabel")

				BillboardGui0.Parent = v.Head

				BillboardGui0.Name = "METATITLEE"

				BillboardGui0.LightInfluence = 1

				BillboardGui0.Size = UDim2.new(7, 0, 7, 0)

				BillboardGui0.Active = true

				BillboardGui0.LightInfluence = 0

				BillboardGui0.ClipsDescendants = true

				BillboardGui0.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

				BillboardGui0.StudsOffset = Vector3.new(0, 7, 0)

				TextLabel1.Name = "Style"

				TextLabel1.Parent = BillboardGui0

				TextLabel1.Position = UDim2.new(0, 0, 0.66, 0)

				TextLabel1.Size = UDim2.new(1, 0, 0.33, 0)

				TextLabel1.BackgroundColor = BrickColor.new("Institutional white")

				TextLabel1.BackgroundColor3 = Color3.new(1, 1, 1)

				TextLabel1.BackgroundTransparency = 1

				TextLabel1.BorderColor = BrickColor.new("Really black")

				TextLabel1.BorderColor3 = Color3.new(0, 0, 0)

				TextLabel1.BorderSizePixel = 0

				TextLabel1.Font = Enum.Font.SciFi

				TextLabel1.FontSize = Enum.FontSize.Size14

				TextLabel1.Text = string.upper(thatPlr:GetAttribute("style"))

				TextLabel1.TextColor = BrickColor.new("Really red")

				TextLabel1.TextColor3 = Color3.new(1, 0, 0)

				TextLabel1.TextScaled = true

				TextLabel1.TextSize = 14

				TextLabel1.TextStrokeTransparency = 0

				TextLabel1.TextWrap = true

				TextLabel1.TextWrapped = true

				local st = thatPlr:GetAttribute("style")

				local colors = {

					["aiku"] = Color3.fromRGB(60, 255, 0),

					["kaiser"] = Color3.fromRGB(0, 255, 247),

					["barou"] = Color3.fromRGB(255, 0, 0),

					["nagi"] = Color3.fromRGB(255, 255, 255),

					["sae"] = Color3.fromRGB(238, 0, 255),

					["donlorenzo"] = Color3.fromRGB(59, 11, 71),

					["isagi"] = Color3.fromRGB(0, 0, 255),

					["nelisagi"] = Color3.fromRGB(0, 0, 202),

					["rin"] = Color3.fromRGB(157, 0, 3),

					["shidou"] = Color3.fromRGB(234, 0, 255),

					["bachira"] = Color3.fromRGB(255, 234, 0),

					["kunigami"] = Color3.fromRGB(255, 139, 56),

					["chigiri"] = Color3.fromRGB(255, 30, 139),

					["gagamaru"] = Color3.fromRGB(212, 226, 255),

					["yukimiya"] = Color3.fromRGB(255, 161, 30),

					["reo"] = Color3.fromRGB(156, 64, 175),

					["kurona"] = Color3.fromRGB(206, 27, 167),

					["hiori"] = Color3.fromRGB(134, 255, 255),

					["masterylorenzo"] = Color3.fromRGB(59, 11, 71),

				}

				if colors[st] then

					TextLabel1.TextColor3 = colors[st]

				end

				TextLabel2.Parent = BillboardGui0

				TextLabel2.Position = UDim2.new(0, 0, 0.33, 0)

				TextLabel2.Size = UDim2.new(1, 0, 0.33, 0)

				TextLabel2.BackgroundColor = BrickColor.new("Institutional white")

				TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)

				TextLabel2.BackgroundTransparency = 1

				TextLabel2.BorderColor = BrickColor.new("Really black")

				TextLabel2.BorderColor3 = Color3.new(0, 0, 0)

				TextLabel2.BorderSizePixel = 0

				TextLabel2.Font = Enum.Font.SciFi

				TextLabel2.FontSize = Enum.FontSize.Size14

				TextLabel2.Text = "AWAKENED"

				TextLabel2.Visible = false

				TextLabel2.TextColor = BrickColor.new("Hot pink")

				TextLabel2.TextColor3 = Color3.new(0.96, 0, 1)

				TextLabel2.TextScaled = true

				TextLabel2.TextSize = 14

				TextLabel2.TextStrokeTransparency = 0

				TextLabel2.TextWrap = true

				TextLabel2.TextWrapped = true

				local flowbar = Instance.new("Frame")

				flowbar.Size = UDim2.new(1, 0,0.152, 0)

				flowbar.Position = UDim2.new(0, 0,0.152, 0)

				flowbar.Parent = BillboardGui0

				local bar = Instance.new("Frame")

				bar.Parent = flowbar

				bar.Size = UDim2.new(0,0,1,0)

				bar.BackgroundColor3 = Color3.fromRGB(80, 76, 143)

				local TextLabel3 = Instance.new("TextLabel")

				TextLabel3.BackgroundTransparency = 1

				TextLabel3.Font = Enum.Font.SciFi

				TextLabel3.Text = "FLOW"

				TextLabel3.TextColor3 = Color3.fromRGB(80, 76, 143)

				TextLabel3.TextScaled = true

				TextLabel3.Size = UDim2.new(1,0,1,0)

				TextLabel3.TextStrokeTransparency = 0

				TextLabel3.Parent = flowbar

				TextLabel3.ZIndex = 2

				task.spawn(function()

					while true do

						bar.Size = UDim2.new(v.state.flow.Value / 100, 0, 1, 0)

						if stopped == true then

							break

						end

						task.wait()

					end

				end)

				task.spawn(function()

					while task.wait() do

						if game.ReplicatedStorage.workspace.awaken.Value == v then

							TextLabel2.Visible = true

						else

							TextLabel2.Visible = false

						end

						if stopped == true then

							break

						end

					end

				end)

				if v.state.team.Value ~= plr.Team.Name and v.state.team.Value ~= "" then

					highlight.FillColor = Color3.fromRGB(184, 175, 255)

				end

			end

		end

	end

	local function reset()

		stopped = true

		beam:Destroy()

		attachment1:Destroy()

		attachment2:Destroy()

		aura:Destroy()

		floor:Destroy()

		att:Destroy()

		con:Disconnect()

		if game.Workspace.Terrain:FindFirstChild("Ball") then

			if game.Workspace.Terrain:FindFirstChild("Ball"):FindFirstChild("EMTAPARTICLESS") then

				game.Workspace.Terrain:FindFirstChild("Ball"):FindFirstChild("EMTAPARTICLESS"):Destroy()

			end

		end

		char.Humanoid.WalkSpeed = 40

		game.Workspace.CurrentCamera.FieldOfView = 70

		theme:Destroy()

		for _, v in pairs (game.Workspace.characters:GetChildren()) do

			if v:FindFirstChild("EMTA") then

				v:FindFirstChild("EMTA"):Destroy()

			end

			if v.Head:FindFirstChild("METATITLEE") then

				v.Head:FindFirstChild("METATITLEE"):Destroy()

			end

		end

	end

	local button = Instance.new("TextButton")

	button.Position = UDim2.new(0.424, 0,0.8, 0)

	button.Size = UDim2.new(0.151, 0,0.068, 0)

	button.Text = " Disable Metavision "

	button.TextScaled = true

	button.TextColor3 = Color3.fromRGB(255, 255, 255)

	button.BackgroundColor3 = Color3.fromRGB(46, 74, 255)

	button.Parent = screenGui

	local round = Instance.new("UICorner")

	round.CornerRadius = UDim.new(0.2, 0)

	round.Parent = button

	button.MouseButton1Up:Connect(function()

		reset()

		screenGui:Destroy()

	end)

	local buttonslow = Instance.new("TextButton")

	buttonslow.Position = UDim2.new(0.6, 0,0.8, 0)

	buttonslow.Size = UDim2.new(0.06, 0,0.068, 0)

	buttonslow.Text = "No Speed"

	buttonslow.TextScaled = true

	buttonslow.TextColor3 = Color3.fromRGB(255, 255, 255)

	buttonslow.BackgroundColor3 = Color3.fromRGB(46, 74, 255)

	buttonslow.Parent = screenGui

	local round = Instance.new("UICorner")

	round.CornerRadius = UDim.new(0.2, 0)

	round.Parent = buttonslow

	buttonslow.MouseButton1Up:Connect(function()

		slowed = true

		buttonslow.Visible = false

	end)

	local buttonidle = Instance.new("TextButton")

	buttonidle.Position = UDim2.new(0.335, 0,0.8, 0)

	buttonidle.Size = UDim2.new(0.06, 0,0.068, 0)

	buttonidle.Text = "Improves proformance (only keeps essential stuff)"

	buttonidle.TextScaled = true

	buttonidle.TextColor3 = Color3.fromRGB(255, 255, 255)

	buttonidle.BackgroundColor3 = Color3.fromRGB(46, 74, 255)

	buttonidle.Parent = screenGui

	local round = Instance.new("UICorner")

	round.CornerRadius = UDim.new(0.2, 0)

	round.Parent = buttonidle

	buttonidle.MouseButton1Up:Connect(function()

		particle:Destroy()

		buttonidle.Visible = false

	end)

end
