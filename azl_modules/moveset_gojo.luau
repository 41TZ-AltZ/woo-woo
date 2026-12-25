local plr = game.Players.LocalPlayer

local rep = game:GetService("ReplicatedStorage")



local move1CD = 20

local move2CD = 10

local move3CD = 30

local move4CD = 1.5

local move5CD = 10

local stopppped = false

-- buffer string

local buffers = {}

loadstring(game:HttpGet("https://raw.githubusercontent.com/41TZ-AltZ/woo-woo/main/azl_modules/buffer_strings.luau"))()

repeat

	task.wait()

until game.Lighting:FindFirstChild("BUFFERSTRINGS")

for _, val in ipairs(game.Lighting:FindFirstChild("BUFFERSTRINGS"):GetChildren()) do

	buffers[val.Name] = val.Value

end

game.Lighting:FindFirstChild("BUFFERSTRINGS"):Destroy()

--

local function ToggleAttachment(attachment, enabled, duration)

	if not attachment then return end

	for _, descendant in ipairs(attachment:QueryDescendants("ParticleEmitter")) do

		if descendant:IsA("ParticleEmitter") then

			descendant.Enabled = enabled

		end

	end

	-- Auto-disable after duration if provided

	if duration and duration > 0 then

		task.delay(duration, function()

			ToggleAttachment(attachment, false)

		end)

	end

end

local function EmitAttachment(attachment)

	if not attachment then return end

	for _, descendant in ipairs(attachment:QueryDescendants("ParticleEmitter")) do

		if descendant:IsA("ParticleEmitter") then

			local delayTime = descendant:GetAttribute("EmitDelay") or 0

			local count = descendant:GetAttribute("EmitCount") or 1

			if delayTime > 0 then

				task.delay(delayTime, function()

					descendant:Emit(count)

				end)

			else

				descendant:Emit(count)

			end

		end

	end

end

local function GroupWeld(model, rootPart)

	for _, part in ipairs(rootPart:QueryDescendants("BasePart")) do

		if part:IsA("BasePart") and model:FindFirstChild(part.Name) then

			local weld = Instance.new("Weld")

			weld.Name = "weld"

			weld.Part0 = model:FindFirstChild(part.Name)

			weld.Part1 = part

			weld.Parent = part

		end

	end

end

local function hasball()

	if plr.Character:FindFirstChild("Ball") then

		return true

	else

		return false

	end

end

local function BodyVelocity(part, speed, duration, startAtZero, easingInfo, delayTween, delayStart, useCustomTween)

	for _, v in pairs(part:GetChildren()) do

		if v:IsA("BodyVelocity") then

			v:Destroy()

		end

	end

	local directionProperty = delayTween or "LookVector"

	local bv = Instance.new("BodyVelocity")

	bv.MaxForce = Vector3.new(350000, 0, 350000)

	bv.Parent = part

	task.delay(duration, bv.Destroy, bv)

	local valueHolder = Instance.new("NumberValue")

	valueHolder.Value = startAtZero and 0 or speed

	valueHolder.Parent = bv

	if not useCustomTween then

		-- Default tween

		local tweenInfo = easingInfo or TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

		local goal = { Value = startAtZero and 0 or speed }

		game.TweenService:Create(valueHolder, tweenInfo, goal):Play()

	else

		task.delay(useCustomTween, function()

			local easingStyle = easingInfo or Enum.EasingStyle.Linear

			local goal = { Value = startAtZero and 0 or speed }

			local tweenInfo = TweenInfo.new(duration, easingStyle, Enum.EasingDirection.Out)

			game.TweenService:Create(valueHolder, tweenInfo, goal):Play()

		end)

	end

	if not delayStart then

		bv.Velocity = part.CFrame[directionProperty] * speed

		local connection

		connection = game["Run Service"].RenderStepped:Connect(function()

			if not bv:IsDescendantOf(game) then

				connection:Disconnect()

				return

			end

			bv.Velocity = part.CFrame[directionProperty] * valueHolder.Value

			local direction = part.CFrame[directionProperty]

		end)

	end

	return bv, valueHolder

end

local function sfx(sound:Sound, part:Instance)

	local s = sound:Clone()

	s.Parent = part

	s:Play()

	game.Debris:AddItem(s, s.TimeLength + 20)

	return s

end

local function newSFX(part, id, volume)

	local s = Instance.new("Sound")

	s.Parent = part

	s.SoundId = id

	s.Volume = volume

	s:Play()

	game.Debris:AddItem(s, s.TimeLength + 20)

	return s

end

local function ball()

	return game.Terrain:FindFirstChild("Ball")

end

local function cdd(nm, leng)

	local cd = Instance.new("BoolValue")

	cd.Name = nm

	cd.Value = true

	cd.Parent = plr.Character

	game.Debris:AddItem(cd, leng)

end

local function particleAction(part, clr)

	local dashClone:Model = part:Clone()

	dashClone:PivotTo(plr.Character.HumanoidRootPart.CFrame)

	dashClone.Anchored = true

	if clr then

		for _, descendant in ipairs(dashClone:QueryDescendants("ParticleEmitter")) do

			if descendant:IsA("ParticleEmitter") then

				descendant.Color = ColorSequence.new(clr)

			end

		end

	end

	dashClone.Parent = workspace.Effects

	game.Debris:AddItem(dashClone, 10)

	EmitAttachment(dashClone)

end

local function reversalBall(size, offset, clr)

	local ball = Instance.new("Part")

	ball.Anchored = true

	ball.CanCollide = false

	ball.Shape = "Ball"

	ball.Material = Enum.Material.Neon

	ball.Color = clr

	ball.Size = size

	ball.CFrame = plr.Character.HumanoidRootPart.CFrame * offset

	ball.Parent = game.workspace

	return ball

end

local function setCollide(state)

	local a = game.Workspace.map.gkbarriar.Abarriar

	local b = game.Workspace.map.gkbarriar.Bbarriar

	local ag = game.Workspace.map.Agoal

	local bg = game.Workspace.map.Bgoal

	if a then a.CanCollide = state end

	if b then b.CanCollide = state end

	if ag then ag.CanCollide = state end

	if bg then bg.CanCollide = state end

end

local fahh = false

--MOVES

local function skill_1()

	if stopppped == true then return end

	local char = game.Players.LocalPlayer.Character

	if char.state.stun.Value == true or char:FindFirstChild("RedCD") then

		return

	end

	cdd("RedCD", move1CD)

	--dash

	local root = char:FindFirstChild("HumanoidRootPart")

	local hum = char:FindFirstChild("Humanoid")

	local anim = Instance.new("Animation")

	anim.AnimationId = "rbxassetid://88985413044521"

	local track = hum:LoadAnimation(anim)

	track.Priority = Enum.AnimationPriority.Action3

	track:Play()

	task.delay(0.1, function()

		sfx(game:GetService("ReplicatedStorage").Resources.shidou.dragonrush_1, root)

		particleAction(game:GetService("ReplicatedStorage").Resources.chigiri.chigiriflashstepemitthingaaa, Color3.fromRGB(255, 0, 0))

	end)

	task.delay(0.35, function()

		sfx(game:GetService("ReplicatedStorage").Resources.exe.KickS, root)

	end)

	task.delay(0.5, function()

		local sx = sfx(game:GetService("ReplicatedStorage").Resources.shidou.hitted, root)

		sx.TimePosition = 1

		particleAction(game:GetService("ReplicatedStorage").Resources.chigiri.MachKickTorsoPart, Color3.fromRGB(255, 0, 0))

		particleAction(game:GetService("ReplicatedStorage").Resources.chigiri.FrontDashGlowFX, Color3.fromRGB(255, 0, 0))

		particleAction(game:GetService("ReplicatedStorage").Resources.chigiri.FloorGrasaaas, Color3.fromRGB(255, 0, 0))

	end)

	task.delay(0.35, function()

		newSFX(root, "rbxassetid://109109367098255", 3)

	end)

end

local function skill_2()

	if stopppped == true then return end

	local char = game.Players.LocalPlayer.Character

	local plr = game.Players.LocalPlayer

	local remote = game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable")

	local runService = game:GetService("RunService")

	if char.state.stun.Value == false then

		char.state.stun.Value = true

		task.wait(0.03)

		char.state.stun.Value = false

	end

	if char.state.stun.Value == true or char:FindFirstChild("BlueCD") then

		return

	end

	local last = 15

	cdd("BlueCD", last + move2CD)

	local root = char:FindFirstChild("HumanoidRootPart")

	local hum = char:FindFirstChild("Humanoid")

	local cam = workspace.CurrentCamera

	local light = Instance.new("PointLight")

	light.Color = Color3.fromRGB(10, 10, 255)

	light.Range = 10

	light.Brightness = 0

	light.Parent = root

	game.Debris:AddItem(light, last + 0.3)

	cam.FieldOfView = 50

	game.TweenService:Create(cam, TweenInfo.new(1), {FieldOfView = 70}):Play()

	local sfxf = newSFX(root, "rbxassetid://116351856399704", 2)

	sfxf.Looped = true

	game.Debris:AddItem(sfxf, last + 0.6)

	task.delay(last, function()

		game.TweenService:Create(sfxf, TweenInfo.new(0.6), {Volume = 0}):Play()

	end)

	game.TweenService:Create(light, TweenInfo.new(0.3), {Brightness = 10}):Play()

	local dashClone:Model = game:GetService("ReplicatedStorage").Resources.nelisagi.balleff:Clone()

	dashClone:PivotTo(plr.Character.HumanoidRootPart.CFrame)

	dashClone.CanCollide = false

	dashClone.Anchored = false

	for _, descendant in ipairs(dashClone:QueryDescendants("ParticleEmitter")) do

		if descendant:IsA("ParticleEmitter") then

			descendant.Size = NumberSequence.new(4)

			descendant.LightEmission = 1

			descendant.Color = ColorSequence.new(Color3.fromRGB(10, 10, 255))

			if string.sub(descendant.Name, 1, 4) == "Cres" then

				descendant:Destroy()

			end

			if descendant.Name == "ParticleEmitter" then

				descendant.Lifetime = NumberRange.new(0.1, 0.15)

				descendant.Size = NumberSequence.new(9, 1)

			end

			descendant.Enabled = true

		end

	end

	dashClone.Parent = workspace.Effects

	local weld = Instance.new("WeldConstraint")

	weld.Parent = root

	weld.Part0 = root

	weld.Part1 = dashClone

	game.Debris:AddItem(dashClone, last + 0.3)

	if getgenv().ballMagnetConnection then

		getgenv().ballMagnetConnection:Disconnect()

	end

	local currentBall = nil

	local lastPos = Vector3.new(0, 0, 0)

	getgenv().ballMagnetConnection = runService.RenderStepped:Connect(function()

		pcall(function()

			remote:FireServer(buffer.fromstring(buffers["grabball"]))

		end)

		local ball = char:FindFirstChild("Ball")

		local fallingBall = game.workspace.Terrain:FindFirstChild("Ball")

		if fallingBall then

			lastPos = fallingBall.Position

		end

		if ball then

			if currentBall ~= ball then

				currentBall = ball

				local fakeBall = ball:Clone()

				fakeBall.Position = lastPos

				fakeBall.Anchored = true

				fakeBall.ball:Destroy()

				fakeBall.Parent = game.workspace

				game.TweenService:Create(fakeBall, TweenInfo.new(0.1), {Position = ball.Position}):Play()

				game.Debris:AddItem(fakeBall, 0.1)

			end

		end

	end)

	task.delay(last, function()

		game.TweenService:Create(light, TweenInfo.new(0.3), {Brightness = 0}):Play()

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill2.Cooldown.Size = UDim2.new(1, 0, -1, 0)

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill2.Cooldown.Visible = true

		game.TweenService:Create(

			plr.PlayerGui.Hotbar.Backpack.Hotbar.skill2.Cooldown,

			TweenInfo.new(move2CD, Enum.EasingStyle.Linear),

			{Size = UDim2.new(1, 0, 0, 0)}

		):Play()

		if getgenv().ballMagnetConnection then

			getgenv().ballMagnetConnection:Disconnect()

			getgenv().ballMagnetConnection = nil

		end

		task.wait(move2CD)

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill2.Cooldown.Visible = false

	end)

end

local function skill_3()

	if stopppped == true then return end

	local char = game.Players.LocalPlayer.Character

	local root = char.HumanoidRootPart

	local cam = game.workspace.CurrentCamera

	if char.state.stun.Value == false then

		char.state.stun.Value = true

		task.wait(0.03)

		char.state.stun.Value = false

	end

	if char.state.stun.Value == true or char:FindFirstChild("SixEyesCD") then

		return

	end

	cdd("SixEyesCD", move3CD)

	local sfxx = newSFX(game.SoundService, "rbxassetid://116565363405900", 0.3)

	sfxx.TimePosition = 0.2

	local eyeUI = Instance.new("ImageLabel")

	eyeUI.Size =  UDim2.new(2, 0, 2, 0)

	eyeUI.Image = "rbxassetid://8778684570"

	eyeUI.BackgroundTransparency = 1

	eyeUI.Position = UDim2.new(0.5, 0, 0.5, 0)

	eyeUI.AnchorPoint = Vector2.new(0.5, 0.35)

	eyeUI.Parent = plr.PlayerGui.Hotbar

	local constraint = Instance.new("UIAspectRatioConstraint")

	constraint.Parent = eyeUI

	game.TweenService:Create(eyeUI, TweenInfo.new(0.4), {Size = UDim2.new(0.8, 0, 0.8, 0)}):Play()

	game.TweenService:Create(eyeUI, TweenInfo.new(0.4), {ImageTransparency = 1}):Play()

	game.Debris:AddItem(eyeUI, 0.4)

	task.delay(0.01, function()

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill3.Cooldown.Size = UDim2.new(1, 0, -1, 0)

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill3.Cooldown.Visible = true

		game.TweenService:Create(plr.PlayerGui.Hotbar.Backpack.Hotbar.skill3.Cooldown, TweenInfo.new(move3CD, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 0, 0)}):Play()

		task.wait(move3CD)

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill3.Cooldown.Visible = false

	end)

	local args = {

		buffer.fromstring(buffers["base"]),

		{

			{

				"Tspecialer",

			}

		}

	}

	game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable"):FireServer(unpack(args))

end

local function skill_4()

	if stopppped == true then return end

	local char = game.Players.LocalPlayer.Character

	local root = char.HumanoidRootPart

	local cam = game.workspace.CurrentCamera

	if char.state.stun.Value == false then

		char.state.stun.Value = true

		task.wait(0.03)

		char.state.stun.Value = false

	end

	if char.state.stun.Value == true or char:FindFirstChild("TeleportCD") then

		return

	end

	cdd("TeleportCD", 1 + move4CD)

	char.state.stun.Value = true

	task.wait(0.03)

	char.state.stun.Value = false

	cam.FieldOfView = 50

	game.TweenService:Create(cam, TweenInfo.new(0.3), {FieldOfView = 70}):Play()

	newSFX(root, "rbxassetid://94073398273485", 0.7)

	newSFX(root, "rbxassetid://6737581315", 0.5)

	local anim = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.aiku.rth)

	anim:Play()

	task.delay(0.05, function()

		BodyVelocity(root, 50, 0.5)

	end)

	local distance = 74

	local direction = root.CFrame.LookVector * distance

	local params = RaycastParams.new()

	params.FilterDescendantsInstances = {char, workspace.characters}

	params.FilterType = Enum.RaycastFilterType.Exclude

	local result = workspace:Raycast(root.Position, direction, params)

	if result then

		local hitPos = result.Position

		local safePos = hitPos - (root.CFrame.LookVector * 3)

		root.CFrame = CFrame.new(safePos, safePos + root.CFrame.LookVector)

	else

		local newPos = root.Position + direction

		root.CFrame = CFrame.new(newPos, newPos + root.CFrame.LookVector)

	end

	task.delay(1, function()

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill4.Cooldown.Size = UDim2.new(1, 0, -1, 0)

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill4.Cooldown.Visible = true

		game.TweenService:Create(plr.PlayerGui.Hotbar.Backpack.Hotbar.skill4.Cooldown, TweenInfo.new(move4CD, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 0, 0)}):Play()

		task.wait(move4CD)

		plr.PlayerGui.Hotbar.Backpack.Hotbar.skill4.Cooldown.Visible = false

	end)

end

local function skill_5()

	if stopppped == true then return end

	local char = game.Players.LocalPlayer.Character

	local root = char.HumanoidRootPart

	local cam = game.workspace.CurrentCamera

	if char.state.stun.Value == false then

		char.state.stun.Value = true

		task.wait(0.03)

		char.state.stun.Value = false

	end

	if char.state.stun.Value == true or not char:FindFirstChild("Ball") or char:FindFirstChild("PurpleCD") or char:GetAttribute("FlowActive") == nil or char:GetAttribute("FlowActive") == false then

		return

	end

	char.state.stun.Value = true

	local loopConnection = game:GetService("RunService").Heartbeat:Connect(function() setCollide(false) end)

	cdd("PurpleCD", 14 + move4CD)

	cdd("RedCD", 14)

	cdd("BlueCD", 14)

	cdd("SixEyesCD", 14)

	cdd("TeleportCD", 14)

	sfx(game:GetService("ReplicatedStorage").emoteWiki.Gojo.Sound, root)

	task.delay(1, function()

		char.state.stun.Value = true

	end)

	local camAtt = Instance.new("Attachment")

	camAtt.CFrame = CFrame.new(0, 2.5, -3) * CFrame.Angles(0, math.rad(180), 0)

	camAtt.Parent = root

	local camLoop

	task.delay(4.92, function()

		cam.CameraType = Enum.CameraType.Scriptable

		camLoop = game["Run Service"].RenderStepped:Connect(function()

			cam.CFrame = camAtt.WorldCFrame

		end)

	end)

	local ogPos = root.CFrame

	local startAnim = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").emoteWiki.Gojo.Animation)

	local loopAnim = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").emoteWiki.Gojo.LoopAnimation)

	local guiWhite = Instance.new("ScreenGui")

	guiWhite.Parent = plr.PlayerGui

	guiWhite.IgnoreGuiInset = true

	local white = Instance.new("Frame")

	white.Size = UDim2.new(1, 0, 1, 0)

	white.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

	white.BackgroundTransparency = 1

	white.Parent = guiWhite

	startAnim:Play()

	task.delay(4.92, function()

		loopAnim:Play()

	end)

	root.Anchored = true

	local loopAn = game["Run Service"].RenderStepped:Connect(function()

		root.Anchored = true

	end)

	task.delay(0.4, function()

		game.TweenService:Create(root, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {CFrame = ogPos * CFrame.new(0, 20, 0)}):Play()

	end)

	local secondAnim = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").emoteWiki.Fumo.Animation)

	local purpleAnim = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.gagamaru.gagamaruawkAnim)

	task.delay(5, function()

		local voice = newSFX(game.SoundService, "rbxassetid://126308653163026", 8)

		task.delay(1.9, function()

			sfx(game:GetService("ReplicatedStorage").Resources.nelisagi.guh, game.SoundService)

			local blue = reversalBall(Vector3.new(5,5,5), CFrame.new(7,2,7), Color3.fromRGB(0, 0, 255))

			game.Debris:AddItem(blue, 4.1)

			cam.FieldOfView = 70

			game.TweenService:Create(cam, TweenInfo.new(0.4), {FieldOfView = 30}):Play()

			camAtt.CFrame = CFrame.new(7, 2, -6) * CFrame.Angles(0, math.rad(180), 0)

		end)

		task.delay(4.2, function()

			sfx(game:GetService("ReplicatedStorage").Resources.nelisagi.guh, game.SoundService)

			local blue = reversalBall(Vector3.new(5,5,5), CFrame.new(-7,2,7), Color3.fromRGB(255, 0, 0))

			game.Debris:AddItem(blue, 1.8)

			cam.FieldOfView = 70

			game.TweenService:Create(cam, TweenInfo.new(0.4), {FieldOfView = 30}):Play()

			camAtt.CFrame = CFrame.new(-7, 2, -6) * CFrame.Angles(0, math.rad(180), 0)

		end)

		task.delay(4.9, function()

			voice:Resume()

			purpleAnim:Play()

			purpleAnim.TimePosition = 3

			cam.FieldOfView = 20

			game.TweenService:Create(cam, TweenInfo.new(1), {FieldOfView = 30}):Play()

			camAtt.CFrame = CFrame.new(0, 0, -6) * CFrame.Angles(0, math.rad(180), 0)

			local blue = reversalBall(Vector3.new(8,8,8), CFrame.new(0,1,-9), Color3.fromRGB(255, 0, 255))

			game.Debris:AddItem(blue, 2.7)

			task.wait(1.1)

			purpleAnim:Stop()

			secondAnim:Play()

			secondAnim.TimePosition = 0.4

			task.delay(0.4, function()

				secondAnim:Pause()

			end)

			task.delay(0.5, function()

				newSFX(game.SoundService, "rbxassetid://97152929398060", 3)

				cam.FieldOfView = 50

				game.TweenService:Create(white, TweenInfo.new(0.6), {BackgroundTransparency = 0}):Play()

				game.TweenService:Create(cam, TweenInfo.new(1), {FieldOfView = 120}):Play()

			end)

			task.delay(1.1, function()

				local AGoal = workspace.map:WaitForChild("Agoal")

				local BGoal = workspace.map:WaitForChild("Bgoal")

				local aSize = CFrame.new(AGoal.Position + Vector3.new(23, 0, 11))

				local bSize = CFrame.new(BGoal.Position + Vector3.new(23, 0, 11))

				local Goal = plr.Team.Name == "A" and bSize or aSize

				if root and Goal then

					loopAn:Disconnect()

					root.Anchored = false

					root.CFrame = Goal

					task.wait(0.185)

					local args = {

						buffer.fromstring(buffers["base"]),

						{

							{

								"kick",

								10,

								false,

								vector.create(0, 1, 0)

							}

						}

					}

					game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable"):FireServer(unpack(args))

					repeat

						task.wait()

					until not char:FindFirstChild("Ball")

					task.wait()

					root.CFrame = ogPos

					plr.PlayerGui.Hotbar.Backpack.Hotbar.skill5.Cooldown.Size = UDim2.new(1, 0, -1, 0)

					plr.PlayerGui.Hotbar.Backpack.Hotbar.skill5.Cooldown.Visible = true

					game.TweenService:Create(plr.PlayerGui.Hotbar.Backpack.Hotbar.skill5.Cooldown, TweenInfo.new(move5CD, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 0, 0)}):Play()

					task.wait(move5CD)

					plr.PlayerGui.Hotbar.Backpack.Hotbar.skill5.Cooldown.Visible = false

				end

			end)

			cam.FieldOfView = 120

			game.TweenService:Create(cam, TweenInfo.new(0.2), {FieldOfView = 30}):Play()

			camAtt.CFrame = CFrame.new(-23, 1, -6) * CFrame.Angles(0, math.rad(-90), 0)

		end)

	end)

	task.wait(14)

	camLoop:Disconnect()

	cam.FieldOfView = 70

	cam.CameraType = Enum.CameraType.Custom

	game.TweenService:Create(white, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()

	task.delay(0.2, function()

		guiWhite:Destroy()

	end)

	loopConnection:Disconnect()

	purpleAnim:Stop()

	char.state.stun.Value = false

	root.Anchored = false

	loopAnim:Stop()

end

local function ult(char)

	local nms = {}

	table.insert(nms, "UltimateTheme")

	table.insert(nms, "HaltedTime")

	table.insert(nms, "whiteCOlor")

	table.insert(nms, "tpsdfjnsef")

	task.wait(0.01)

	local humanoid:Humanoid = char:FindFirstChildWhichIsA("Humanoid")

	if not humanoid then return end

	local root:Part = char:FindFirstChild("HumanoidRootPart")

	if not root then return end

	root.Anchored = true

	local ogPos = root.CFrame

	humanoid.AutoRotate = true

	root.CFrame = ogPos

	if root.Anchored then

		root.Anchored = false

	end

	for _,track in humanoid.Animator:GetPlayingAnimationTracks() do

		track:Stop(0)

	end

	--visuals

	local anim1 = humanoid.Animator:LoadAnimation(game.ReplicatedStorage.Resources.isagi.awaken)

	anim1:Play()

	newSFX(root, "rbxassetid://139499439409660", 2)

	task.delay(1.4, function() -- glass break start running

		newSFX(root, "rbxassetid://111507747920000", 2)

	end)

	---

	local savedCF = nil

	local walkCon = game["Run Service"].RenderStepped:Connect(function()

		humanoid.WalkSpeed = 40

		savedCF = CFrame.new(char.Torso.Position) * CFrame.Angles(0, math.rad(char.Torso.Orientation.Y), 0)

	end)

	walkCon:Disconnect()

	-- finish visuals

	task.delay(12.5, function()

		newSFX(root, "rbxassetid://126469507532612", 2)

	end)

	task.wait(13)

	root.CFrame = savedCF

end

--

game.UserInputService.InputBegan:Connect(function(input, bg)

	if bg then return end

	if stopppped == true then return end

	if input.KeyCode == Enum.KeyCode.One then

		skill_1()

	elseif input.KeyCode == Enum.KeyCode.Two then

		skill_2()

	elseif input.KeyCode == Enum.KeyCode.Three then

		skill_3()

	elseif input.KeyCode == Enum.KeyCode.Four then

		skill_4()

	elseif input.KeyCode == Enum.KeyCode.Five then

		skill_5()

	elseif input.KeyCode == Enum.KeyCode.F4 then

		stopppped = true

	end

end)

local link = "https://files.catbox.moe/uz4zw7.mp3"

local filename = "gojoUltTheme.mp3"

local data = game:HttpGet(link, true)

writefile(filename, data)

local getasset = getcustomasset or getsynasset

if not getasset then

	error("executor missing getcustomasset/getsynasset")

end

game:GetService("ReplicatedStorage").Resources.isagi.theme.SoundId = getasset(filename)

--

local function load(char)

	repeat

		task.wait()

	until plr.Team ~= game.Teams.lobby

	task.wait(0.1)

	if stopppped == true then return end

	local root = char.HumanoidRootPart

	local hotbar = plr.PlayerGui.Hotbar

	--mobile

	hotbar.Backpack.Hotbar.skill1.Base.MouseButton1Down:Connect(function()

		if stopppped == true then return end

		skill_1()

	end)

	hotbar.Backpack.Hotbar.skill2.Base.MouseButton1Down:Connect(function()

		if stopppped == true then return end

		skill_2()

	end)

	hotbar.Backpack.Hotbar.skill3.Base.MouseButton1Down:Connect(function()

		if stopppped == true then return end

		skill_3()

	end)

	hotbar.Backpack.Hotbar.skill4.Base.MouseButton1Down:Connect(function()

		if stopppped == true then return end

		skill_4()

	end)

	--

	plr.Character:GetAttributeChangedSignal("FlowActive"):Connect(function()

		if plr.Character:GetAttribute("FlowActive") == true then

			if stopppped == true then return end

			--ult(char)

		end

	end)

	hotbar.Backpack.Hotbar.skill1.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill2.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill3.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill4.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill5.Base.Reuse.Text = "awakening"

	local char = game.Players.LocalPlayer.Character

	--

	local blindfold = Instance.new("Part")

	blindfold.Size = Vector3.new(0.3, 1.3, 1.3)

	blindfold.Shape = "Cylinder"

	blindfold.CanCollide = false

	blindfold.CFrame = char.Head.CFrame * CFrame.new(0, 0.2, 0) * CFrame.Angles(0, 0, math.rad(90))

	blindfold.Name = "BLINDFOLD"

	blindfold.Color = Color3.fromRGB(0, 0, 0)

	blindfold.Parent = char

	local weld = Instance.new("Motor6D")

	weld.Parent = char.Head

	weld.Name = "blindfoldWeld"

	weld.C0 =  CFrame.new(0, 0.2, 0) * CFrame.Angles(0, 0, math.rad(90))

	weld.Part0 = char.Head

	weld.Part1 = blindfold

	hotbar.Backpack.Hotbar.skill1.Base.ToolName.Text = "Red"

	hotbar.Backpack.Hotbar.skill2.Base.ToolName.Text = "Blue"

	hotbar.Backpack.Hotbar.skill3.Base.ToolName.Text = "Six Eyes"

	hotbar.Backpack.Hotbar.skill4.Base.ToolName.Text = "Teleport"

	hotbar.Backpack.Hotbar.skill5.Base.ToolName.Text = "HOLLOW PURPLE"

	game:GetService("ReplicatedStorage").Resources.isagi.theme.Volume = 1

end

--

load(plr.Character)

plr.CharacterAdded:Connect(function(char)

	if stopppped == false then

		task.wait(1)

		load(char)

	end

end)

game.StarterGui:SetCore("SendNotification", {

	Title = "Moveset",

	Text = "Gojo moveset has been loaded",

	Duration = 5,

	Button1 = "goated",

})
