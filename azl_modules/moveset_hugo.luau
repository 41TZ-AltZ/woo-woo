local plr = game.Players.LocalPlayer

local cam = game.Workspace.CurrentCamera

local TweenService = game:GetService("TweenService")

local byteNet = game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable")

local mouse = plr:GetMouse()



local stopped = false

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

task.spawn(function()

	local link = "https://files.catbox.moe/n0ux31.mp3"

	local filename = "hugoThemeV2.mp3"

	local data = game:HttpGet(link, true)

	writefile(filename, data)

	local getasset = getcustomasset or getsynasset

	if not getasset then

		error("executor missing getcustomasset/getsynasset")

	end

	game.ReplicatedStorage.Resources.kunigami.kunigami_theme.SoundId = getasset(filename)

	game.ReplicatedStorage.Resources.kunigami.kunigami_theme.TimePosition = 0.1

end)

--sfx--

local dribbleSFX = Instance.new("Sound")

task.spawn(function()

	local link = "https://files.catbox.moe/ah91f2.MP3"

	local filename = "hugoDribbleSFX.mp3"

	local data = game:HttpGet(link, true)

	writefile(filename, data)

	local getasset = getcustomasset or getsynasset

	if not getasset then

		error("executor missing getcustomasset/getsynasset")

	end

	dribbleSFX.SoundId = getasset(filename)

	dribbleSFX.Volume = 2

	dribbleSFX.Name = "hugoDribbleSFX"

	dribbleSFX.Parent = game.ReplicatedStorage.Resources.kunigami

end)

local windupSFX = Instance.new("Sound")

task.spawn(function()

	local link = "https://files.catbox.moe/q76a9l.MP3"

	local filename = "hugoShotSFX.mp3"

	local data = game:HttpGet(link, true)

	writefile(filename, data)

	local getasset = getcustomasset or getsynasset

	if not getasset then

		error("executor missing getcustomasset/getsynasset")

	end

	windupSFX.SoundId = getasset(filename)

	windupSFX.Volume = 2

	windupSFX.Name = "hugoWindUpSFX"

	windupSFX.Parent = game.ReplicatedStorage.Resources.kunigami

end)

task.spawn(function()

	local link = "https://files.catbox.moe/3kv9vy.MP3"

	local filename = "hugoUltSFXV2.mp3"

	local data = game:HttpGet(link, true)

	writefile(filename, data)

	local getasset = getcustomasset or getsynasset

	if not getasset then

		error("executor missing getcustomasset/getsynasset")

	end

	--game.ReplicatedStorage.Resources.kunigami.kunigami_awk.SoundId = getasset(filename)

	--game.ReplicatedStorage.Resources.kunigami.kunigami_awk.Volume = 1.7

end)

-----

local function CancelMove()

	local charg = game.Players.LocalPlayer.Character

	if charg.state.stun.Value == false then

		charg.state.stun.Value = true

		task.wait(0.04)

		charg.state.stun.Value = false

	end

end

local function IsAnimationPlaying(character, animId)

	local humanoid = character:FindFirstChildOfClass("Humanoid")

	if not humanoid then return false end

	local animator = humanoid:FindFirstChildOfClass("Animator")

	if not animator then return false end

	for _, track in pairs(animator:GetPlayingAnimationTracks()) do

		if track.Animation and track.Animation.AnimationId:find(tostring(animId)) then

			return true, track

		end

	end

	return false

end

local function HasBall()

	return game.Players.LocalPlayer.Character:FindFirstChild("Ball")

end

local function Stunned()

	return game.Players.LocalPlayer.Character.state.stun.Value

end

local function IsMoveOnCD(name)

	local hotbar = plr.PlayerGui.Hotbar

	if hotbar and hotbar.Backpack.Hotbar:FindFirstChild(name) then

		local button = hotbar.Backpack.Hotbar:FindFirstChild(name)

		if button.Cooldown.Visible == true then

			return true

		else

			return false

		end

	end

	return false

end

local function DoCDVisual(len, name)

	local hotbar = plr.PlayerGui.Hotbar

	if hotbar and hotbar.Backpack.Hotbar:FindFirstChild(name) then

		local button = hotbar.Backpack.Hotbar:FindFirstChild(name)

		button.Cooldown.Visible = true

		button.Cooldown.Size = UDim2.new(1, 0, -1, 0)

		game.TweenService:Create(button.Cooldown, TweenInfo.new(len, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 0, 0)}):Play()

		task.delay(len, function()

			button.Cooldown.Visible = false

		end)

	end

end

local function CleanEffects(length, exception)

	local cons = {}

	local con2 = {}

	local camCon

	local cam = game.Workspace.CurrentCamera

	exception = exception or {}

	local function IsException(obj)

		if not exception then return false end

		for _, name in pairs(exception) do

			if obj.Name == name then

				return true

			end

		end

		return false

	end

	cons[1] = game.Players.LocalPlayer.Character.ChildAdded:Connect(function(obj: Instance)

		if obj:IsA("Model") and not IsException(obj) then

			obj:Destroy()

		end

	end)

	cons[2] = game.Workspace.Effects.ChildAdded:Connect(function(obj: Instance)

		if obj:IsA("Model") and not IsException(obj) then

			obj:Destroy()

		end

	end)

	cons[3] = game.Lighting.ChildAdded:Connect(function(obj: Instance)

		if not IsException(obj) then

			obj:Destroy()

		end

	end)

	cons[4] = game.Players.LocalPlayer.PlayerGui.ChildAdded:Connect(function(obj: Instance)

		if not IsException(obj) then

			obj:Destroy()

		end

	end)

	camCon = game.Players.LocalPlayer.Character.HumanoidRootPart.ChildAdded:Connect(function(obj: Instance)

		if obj:FindFirstChild("AnimationController") and not IsException(obj) then

			obj:Destroy()

		end

	end)

	local places = {}

	table.insert(places, game.Workspace)

	table.insert(places, game.ReplicatedStorage)

	table.insert(places, game.SoundService)

	for i, v in pairs(places) do

		con2[i] = v.ChildAdded:Connect(function(obj: Instance)

			if obj:IsA("Sound") and not IsException(obj) then

				obj:Destroy()

			end

		end)

	end

	task.delay(length or 1, function()

		for i, v in pairs(cons) do

			v:Disconnect()

			cons[i] = nil

		end

		for i, v in pairs(con2) do

			v:Disconnect()

			con2[i] = nil

		end

		camCon:Disconnect()

	end)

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

local function getClosestPlayerToMouseHit(maxDistance)

	local closestPlayer = nil

	local shortestDistance = maxDistance or math.huge

	local hitPosition = mouse.Hit.Position

	for _, target in pairs(game.Players:GetPlayers()) do

		if target ~= plr 

			and target.Character 

			and target.Character:FindFirstChild("HumanoidRootPart") then

			local hrp = target.Character.HumanoidRootPart

			local distance = (hrp.Position - hitPosition).Magnitude

			if distance < shortestDistance then

				shortestDistance = distance

				closestPlayer = target

			end

		end

	end

	return closestPlayer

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

local function GearVFX()

	local vfx = Instance.new("ParticleEmitter")

	vfx.Size = NumberSequence.new(0.4)

	vfx.Name = "GEARVFX"

	vfx.Color = ColorSequence.new(Color3.fromRGB(88, 88, 88))

	vfx.Texture = "rbxassetid://11715570149"

	vfx.Lifetime = NumberRange.new(0.4)

	vfx.Rate = 20

	vfx.Rotation = NumberRange.new(0, 360)

	vfx.RotSpeed = NumberRange.new(-500, 500)

	vfx.Speed = NumberRange.new(0, 0)

	return vfx

end

local function ExistingSFX(part, sfx)

	local newSFX = sfx:Clone()

	newSFX.Parent = part

	newSFX:Play()

	newSFX.Ended:Connect(function()

		task.wait(1)

		newSFX:Destroy()

	end)

	return newSFX

end

local function newSFX(part, vol, dist, id)

	local newSFXs = Instance.new("Sound")

	newSFXs.SoundId = id

	newSFXs.Volume = vol

	newSFXs.RollOffMaxDistance = dist

	newSFXs.Parent = part

	newSFXs:Play()

	newSFXs.Ended:Connect(function()

		task.wait(1)

		newSFXs:Destroy()

	end)

	return newSFXs

end

local function particleAction(part)

	local dashClone:Model = part:Clone()

	dashClone:PivotTo(plr.Character.HumanoidRootPart.CFrame)

	dashClone.PrimaryPart.Anchored = true

	dashClone.Parent = workspace

	task.delay(0.03, function()

		for _, v in ipairs(dashClone:QueryDescendants("ParticleEmitter")) do

			if v:IsA("Attachment") then

				EmitAttachment(v)

			end

		end

	end)

	game.Debris:AddItem(dashClone, 6)

end

---

local function Skill1(char:Model)

	if IsMoveOnCD("skill1") then return end

	if Stunned() then return end

	local ball = HasBall()

	local root = char.HumanoidRootPart

	local hum = char.Humanoid

	local f = char.DescendantAdded:Connect(function(v)

		if v:IsA("ParticleEmitter") and v.Name ~= "GEARVFX" then

			v.Color = ColorSequence.new(Color3.fromRGB(255, 25, 40))

		end

	end)

	if ball then

		local vfx1 = GearVFX()

		vfx1.Parent = ball

		vfx1.Size = NumberSequence.new(0.4)

		game.Debris:AddItem(vfx1, 2)

		local vfx2 = GearVFX()

		vfx2.Parent = ball

		vfx2.Size = NumberSequence.new(0.2)

		game.Debris:AddItem(vfx2, 2)

	end

	task.delay(2, function()

		f:Disconnect()

	end)

	local dribsf = dribbleSFX:Clone()

	dribsf.Parent = root

	dribsf:Play()

	game.Debris:AddItem(dribsf, 3.5)

end

local function Skill2(char)

	if IsMoveOnCD("skill2") then CancelMove() end

	if Stunned() or IsMoveOnCD("skill2") then return end

	local root = char.HumanoidRootPart

	local hum = char.Humanoid

	local ball = HasBall()

	local f = char.DescendantAdded:Connect(function(v)

		if v:IsA("ParticleEmitter") and v.Name ~= "GEARVFX" then

			v.Color = ColorSequence.new(Color3.fromRGB(255, 25, 40))

		end

	end)

	task.spawn(function()

		repeat task.wait() until workspace:FindFirstChild("Effects")

		local effects = workspace.Effects

		local function applyColor(obj)

			if (obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail")) and obj.Name ~= "GEARVFX" then

				obj.Color = ColorSequence.new(Color3.fromRGB(255, 25, 40))

			end

		end

		for _, v in pairs(effects:GetChildren()) do

			applyColor(v)

		end

		local g = effects.DescendantAdded:Connect(function(v)

			applyColor(v)

		end)

		task.delay(3, function()

			g:Disconnect()

		end)

		local function hookBallTrail(ballTrail)

			for _, v in pairs(ballTrail:QueryDescendants("Instance")) do

				applyColor(v)

			end

			local conn

			conn = ballTrail.DescendantAdded:Connect(function(v)

				applyColor(v)

			end)

			task.delay(4, function()

				if conn then

					conn:Disconnect()

				end

			end)

		end

		for _, v in pairs(effects:GetChildren()) do

			if v.Name == "BallTrail" then

				hookBallTrail(v)

			end

		end

		effects.ChildAdded:Connect(function(v)

			if v.Name == "BallTrail" then

				hookBallTrail(v)

			end

		end)

	end)

	local gear = GearVFX()

	gear.Parent = ball

	gear.Rate = 40

	game.Debris:AddItem(gear, 4)

	local anim = hum.Animator:LoadAnimation(game.ReplicatedStorage.Resources.nelisagi.NeoDirect1)

	anim.Priority = Enum.AnimationPriority.Action4

	anim:Play()

	anim:AdjustSpeed(1.2)

	local sfx = windupSFX:Clone()

	sfx.Parent = root

	sfx:Play()

	game.Debris:AddItem(sfx, 3)

	task.wait(1.02)

	f:Disconnect()

end

local function Skill3(char)

	if IsMoveOnCD("skill3") then CancelMove() end

	if Stunned() or IsMoveOnCD("skill3") then return end

	CancelMove()

	DoCDVisual(10, "skill3")

	local root = char.HumanoidRootPart

	local hum = char.Humanoid

	local function GearFloor(target)

		local targetRoot = target.HumanoidRootPart

		local targetPlr: Player = game.Players:FindFirstChild(target.Name)

		local relitiveSize = math.clamp(targetPlr.leaderstats.goals.Value / 32, 3, 100)

		local floor = Instance.new("Part")

		floor.Size = Vector3.new(0.1, 0.063, 0.1)

		floor.Anchored = true

		floor.Transparency = 1

		floor.CanCollide = false

		floor.CFrame = CFrame.new(targetRoot.Position.X, 0.074, targetRoot.Position.Z)

		floor.Parent = workspace

		game.Debris:AddItem(floor, 7)

		local decal = Instance.new("Decal")

		decal.Transparency = 0.9

		decal.Texture = "rbxassetid://11715570149"

		decal.Face = Enum.NormalId.Top

		decal.Parent = floor

		local rotation = 0

		game:GetService("RunService").RenderStepped:Connect(function(dt)

			if not floor or not target or not targetRoot then return end

			rotation += math.rad(180) * dt

			floor.CFrame = CFrame.new(targetRoot.Position.X, 0.074, targetRoot.Position.Z) * CFrame.Angles(0, rotation, 0)

		end)

		TweenService:Create(

			floor,

			TweenInfo.new(0.2, Enum.EasingStyle.Linear),

			{Size = Vector3.new(relitiveSize, 0.063, relitiveSize)}

		):Play()

		return floor

	end

	local activateSFX = game.ReplicatedStorage.Resources.reo.StanceShift.SFX1:Clone()

	activateSFX.Parent = game.SoundService

	activateSFX:Play()

	game.Debris:AddItem(activateSFX, 2)

	for _, v in pairs(game.Players:GetPlayers()) do

		if v ~= plr then

			if v.Team ~= game.Teams.lobby and v.Team ~= plr.Team then

				GearFloor(v.Character)

			end

		end

	end

end

local function Skill4(char)

	if IsMoveOnCD("skill4") then CancelMove() end

	if Stunned() or IsMoveOnCD("skill4") then return end

	if HasBall() then CancelMove() return end

	CancelMove()

	DoCDVisual(4, "skill4")

	local root = char.HumanoidRootPart

	local hum = char.Humanoid

	local grabbed = false

	local loopStun = game["Run Service"].RenderStepped:Connect(function()

		hum.WalkSpeed = 0

		char.state.stun.Value = true

	end)

	local jumpStartup = hum:LoadAnimation(game:GetService("ReplicatedStorage").Resources.aiku.aikutrapstartup)

	jumpStartup:Play()

	ExistingSFX(root, game:GetService("ReplicatedStorage").Resources.nagi.jump)

	task.wait(0.15)

	task.delay(1, function()

		if char and char.Parent then

			if grabbed == false then

				loopStun:Disconnect()

				hum.WalkSpeed = 40

				char.state.stun.Value = false

			end

		end

	end)

	for _, v in pairs(root:GetChildren()) do

		if v:IsA("BodyVelocity") then

			v:Destroy()

		end

	end

	local bv = Instance.new("BodyVelocity")

	bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)

	bv.Velocity = root.CFrame.LookVector * 200 + Vector3.new(0, 80, 0)

	bv.Parent = root

	game.Debris:AddItem(bv, 0.1)

	local grabbing = true

	local grabBallCon

	grabBallCon = game["Run Service"].RenderStepped:Connect(function()

		if not grabbing then return end

		pcall(function()

			byteNet:FireServer(buffer.fromstring(buffers["grabball"]))

		end)

	end)

	task.delay(1, function()

		grabbing = false

	end)

	local start = tick()

	while tick() - start < 1 do

		if HasBall() then break end

		task.wait()

	end

	grabbing = false

	if grabBallCon then grabBallCon:Disconnect() end

	if not HasBall() then return end

	grabbed = true

	if jumpStartup.IsPlaying then

		jumpStartup:Stop(0)

	end

	for _, v in pairs(root:GetChildren()) do

		if v:IsA("BodyVelocity") then

			v:Destroy()

		end

	end

	root.Anchored = true

	task.spawn(function()

		local bumpSFX = game:GetService("ReplicatedStorage").Resources.kiyora["Twister Pass"].Onball.Sounds["Twister Shot"]:Clone()

		bumpSFX.TimePosition = 0.72

		bumpSFX.Parent = root

		bumpSFX:Play()

		game.Debris:AddItem(bumpSFX, 3)

	end)

	local catchAnim = hum:LoadAnimation(game.ReplicatedStorage.Resources.reo.DefensiveFlow.Animation)

	catchAnim.Priority = Enum.AnimationPriority.Action4

	catchAnim:Play(0)

	task.wait()

	catchAnim.TimePosition = 4

	local camRig = game.ReplicatedStorage.Resources.reo.DefensiveFlow.ReoCam:Clone()

	camRig.PrimaryPart.Anchored = true

	camRig:PivotTo(root.CFrame * CFrame.new(0, -2.4, 0))

	camRig.Parent = game.Workspace

	local camAnim = camRig.AnimationController:LoadAnimation(game.ReplicatedStorage.Resources.reo.DefensiveFlow.CamAnimation)

	camAnim:Play(0)

	task.wait()

	camAnim.TimePosition = 4

	local lastCamCF = cam.CFrame

	cam.CameraType = Enum.CameraType.Scriptable

	cam.FieldOfView = 20

	local camCon = game["Run Service"].RenderStepped:Connect(function()

		root.Anchored = true

		cam.CFrame = camRig:WaitForChild("CamPart").CFrame

	end)

	task.wait(1)

	root.Anchored = false

	cam.FieldOfView = 70

	camCon:Disconnect()

	cam.CFrame = lastCamCF

	cam.CameraType = Enum.CameraType.Custom

	loopStun:Disconnect()

	hum.WalkSpeed = 40

	char.state.stun.Value = false

	camRig:Destroy()

	catchAnim:Stop(0)

end

local function ult(char)

	if Stunned() then return end

	--[[

	local root = char.HumanoidRootPart

	local hum = char.Humanoid

	local nms = {}

	table.insert(nms, "kunigami_theme")

	table.insert(nms, "kunigami_awk")

	table.insert(nms, "UltimateTheme")

	table.insert(nms, "hugoUltPart")

	CleanEffects(17.5, nms)

	task.wait(0.01)

	root.Anchored = true

	hum.AutoRotate = false

	local sphere = game.ReplicatedStorage.Resources.isagi.u20allEffects.Main:Clone()

	sphere.Name = "hugoUltPart"

	sphere:PivotTo(root.CFrame)

	sphere.Parent = game.Workspace

	local ogCamCF = cam.CFrame

	local camOffset = Instance.new("CFrameValue")

	camOffset.Value = CFrame.new(0, 0, -11) * CFrame.Angles(0, math.rad(180), 0)

	local camFov = Instance.new("NumberValue")

	camFov.Value = 20

	cam.CameraType = Enum.CameraType.Scriptable

	local camCon = game["Run Service"].RenderStepped:Connect(function()

		cam.CFrame = root.CFrame * camOffset.Value

		cam.FieldOfView = camFov.Value

	end)

	game.TweenService:Create(camFov, TweenInfo.new(0.2), {Value = 40}):Play()

	task.delay(15, function()

		game.TweenService:Create(camOffset, TweenInfo.new(0.1), {Value = CFrame.new(1, 0, -11) * CFrame.Angles(0, math.rad(180), 0)}):Play()

		task.wait(0.1)

		camOffset.Value = CFrame.new(-0.5, 1.75, -2) * CFrame.Angles(0, math.rad(180), 0)

		game.TweenService:Create(camOffset, TweenInfo.new(0.2), {Value = CFrame.new(-0.25, 1.75, -2) * CFrame.Angles(0, math.rad(180), 0)}):Play()

	end)

	task.wait(17.5)

	sphere:Destroy()

	camCon:Disconnect()

	cam.CFrame = ogCamCF

	cam.CameraType = Enum.CameraType.Custom

	cam.FieldOfView = 70

	root.Anchored = false

	hum.AutoRotate = true

	]]--

end

---

local function SetUp(char)

	if stopped then return end

	repeat

		task.wait()

	until plr.Team ~= game.Teams.lobby

	task.wait(0.1)

	local root = char.HumanoidRootPart

	local hotbar = plr.PlayerGui.Hotbar

	--mobile

	hotbar.Backpack.Hotbar.skill1.Base.MouseButton1Down:Connect(function()

		Skill1(plr.Character)

	end)

	hotbar.Backpack.Hotbar.skill2.Base.MouseButton1Down:Connect(function()

		Skill2(plr.Character)

	end)

	hotbar.Backpack.Hotbar.skill2.Base.MouseButton1Down:Connect(function()

		Skill3(plr.Character)

	end)

	hotbar.Backpack.Hotbar.skill2.Base.MouseButton1Down:Connect(function()

		Skill4(plr.Character)

	end)

	--

	plr.Character:GetAttributeChangedSignal("FlowActive"):Connect(function()

		if plr.Character:GetAttribute("FlowActive") == true then

			if stopped == true then return end

			ult(char)

		end

	end)

	hotbar.Backpack.Hotbar.skill1.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill2.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill3.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill4.Base.Reuse.Text = ""

	hotbar.Backpack.Hotbar.skill5.Visible = false

	hotbar.Backpack.Hotbar.skill1.Base.ToolName.Text = "Gear Steps"

	hotbar.Backpack.Hotbar.skill2.Base.ToolName.Text = "Bait Shot"

	hotbar.Backpack.Hotbar.skill3.Base.ToolName.Text = "Strongest Link"

	hotbar.Backpack.Hotbar.skill4.Base.ToolName.Text = "Chest Trap"

	hotbar.MagicHealth.Awakening.Text = "Flow"

	hotbar.MagicHealth.TextLabel.Text = "Zoom."

	hotbar.MagicHealth.Health.Frame.UIGradient.Color = ColorSequence.new{

		ColorSequenceKeypoint.new(0, Color3.fromRGB(196, 67, 45)),

		ColorSequenceKeypoint.new(1, Color3.fromRGB(134, 43, 32))

	}

end

SetUp(plr.Character)

plr.CharacterAdded:Connect(function(char)

	task.wait(1)

	SetUp(char)

end)

game.UserInputService.InputBegan:Connect(function(input, bg)

	if bg or stopped == true then return end

	if stopped then return end

	if input.KeyCode == Enum.KeyCode.One then

		Skill1(plr.Character)

	elseif input.KeyCode == Enum.KeyCode.Two then

		Skill2(plr.Character)

	elseif input.KeyCode == Enum.KeyCode.Three then

		Skill3(plr.Character)

	elseif input.KeyCode == Enum.KeyCode.Four then

		Skill4(plr.Character)

	elseif input.KeyCode == Enum.KeyCode.F4 then

		print("stopped")

		stopped = true

	end

end)

game.StarterGui:SetCore("SendNotification", {

	Title = "Moveset",

	Text = "hugo moveset has been loaded",

	Duration = 5,

	Button1 = "Ok",

})
