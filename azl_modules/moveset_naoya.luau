local plr = game.Players.LocalPlayer

local rep = game:GetService("ReplicatedStorage")



if plr:GetAttribute("style") ~= "sae" then

	game.StarterGui:SetCore("SendNotification", {

		Title = "Moveset",

		Text = "YOU NEEDA PLAY SAE 😡",

		Duration = 5,

		Button1 = "ok",

	})

	--return

end

local move1CD = 3

local move2CD = 10

local projectionSpeed = 1

local stoppeded = false

local holdingSkill1 = false

local maxProectSpeed = 3

if game.PlaceId == 85946466968831 then

	maxProectSpeed = 5

end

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

local function isAnimationPlayingById(humanoid, animId)

	if not humanoid or not humanoid:IsA("Humanoid") then return false end

	if not animId then return false end

	for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do

		if track.Animation and track.Animation.AnimationId == animId then

			return true

		end

	end

	return false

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

		return plr.Character:FindFirstChild("Ball")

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

	ball.Parent = game.Workspace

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

local function findInFolder(folder, needleName)

	for _, v in pairs(folder:QueryDescendants("Instance")) do

		if v.Name == needleName then

			return v

		end

	end

	return nil

end

local function FlashStep(char)

	local sfx = newSFX(char.HumanoidRootPart, "rbxassetid://81531982625294", 0.5)

	sfx.PlaybackSpeed = 1.3

	sfx:Play()

	local windParticle = game:GetService("ReplicatedStorage").Resources.nagi.nagiheavyleg:Clone()

	windParticle.Parent = char.HumanoidRootPart

	windParticle.CFrame = char.HumanoidRootPart.CFrame

	particleAction(windParticle)

	game.Debris:AddItem(windParticle, 4)

	local og = {}

	for _, v in pairs(char:QueryDescendants("Instance")) do

		if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" and v.Name ~= "VISUALRADAR0" then

			og[v] = v.Transparency

			v.Transparency = 1

		end

	end

	task.spawn(function()

		task.wait(0.09 / projectionSpeed)

		for _, v in pairs(char:QueryDescendants("Instance")) do

			if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" and v.Name ~= "VISUALRADAR0" then

				v.Transparency = og[v]

			end

		end

	end)

	local fake = Instance.new("Model")

	fake.Name = "FAKEPROJECTION"

	for _, v in pairs(char:GetChildren()) do

		if v:IsA("BasePart") then

			local new:BasePart = v:Clone()

			new.Transparency = 0.5

			new.Color = Color3.fromRGB(0, 251, 255)

			new.Parent = fake

			new.Anchored = true

			for _, k in pairs(new:GetChildren()) do

				if not k:IsA("SpecialMesh") then

					k:Destroy()

				end

			end

		end

	end

	fake.Parent = game.Workspace

	game.Debris:AddItem(fake, 0.5)

end

local fahh = false

task.spawn(function()

	while task.wait(1) do

		if holdingSkill1 == false and stoppeded == false then

			projectionSpeed = math.clamp(projectionSpeed - 0.3, 1, maxProectSpeed)

		end

	end

end)

task.spawn(function()

	while task.wait(0.1) do

		if stoppeded == true then

			break

		end

		local hotbar = plr.PlayerGui.Hotbar

		hotbar.Backpack.Hotbar.skill1.Base.ToolName.Text = "Projection " .. math.floor(projectionSpeed * 100) / 100 .. "x"

	end

end)

local function voicelineGui(txt)

	for _, v in pairs(plr.PlayerGui:GetChildren()) do

		if v.Name == "dialogue" then

			v:Destroy()

		end

	end

	local gui = game:GetService("ReplicatedStorage").Resources.dialogue:Clone()

	gui.frame.tem.tName.Text = ""

	gui.Parent = plr.PlayerGui

	gui.frame.Size = UDim2.new(1, 0, 0, 170)

	task.spawn(function()

		for i = 1, #txt do

			gui.frame.tem.tName.Text = string.sub(txt, 1, i)

			if txt:sub(i, i) == "." or txt:sub(i, i) == "!" or txt:sub(i, i) == "?" then

				task.wait(0.5)

			elseif txt:sub(i, i) == "," then

				task.wait(0.2)

			else

				task.wait(0.03)

			end

		end

		task.wait(1.2)

		gui:Destroy()

	end)

end

task.spawn(function()

	while true do

		if stoppeded then break end

		for i = 1, math.random(12,24) do

			task.wait(0.5)

			if stoppeded == true then

				break

			end

		end

		if holdingSkill1 == true then

			if math.random(1,2) == 1 then

				local spe = newSFX(plr.Character.HumanoidRootPart, "rbxassetid://110490555299568", 8)

				spe:Play()

				voicelineGui("Speed.. is weight times force.")

			end

		end

	end

end)

--MOVES

local function skill_1()

	local char:Model = game.Players.LocalPlayer.Character

	local hum = char:FindFirstChild("Humanoid")

	local root:Part = char:FindFirstChild("HumanoidRootPart")

	if char.state.stun.Value == false then

		char.state.stun.Value = true

		task.wait(0.03)

		char.state.stun.Value = false

	end

	if char.state.stun.Value == true or char:FindFirstChild("ProjectionCD") or game.Workspace:FindFirstChild("FAKEPROJECTION") then

		return

	end

	char.state.stun.Value = true

	local sfx = newSFX(char.HumanoidRootPart, "rbxassetid://126200955693341", 5)

	sfx:Play()

	cdd("ProjectionCD", 9999999)

	task.wait(0.03)

	if not isAnimationPlayingById(hum, "rbxassetid://83467654630220") then

		--return

	end

	local runAnim = hum:LoadAnimation(game:GetService("ReplicatedStorage").Resources.barou.barouRun)

	runAnim:Play()

	runAnim:AdjustSpeed(1)

	local bv = nil

	task.spawn(function()

		bv = BodyVelocity(root, 120 * projectionSpeed, 999999)

		while true do

			if holdingSkill1 == false then

				break

			end

			FlashStep(char)

			bv = BodyVelocity(root, 120 * projectionSpeed, 999999)

			runAnim:AdjustSpeed(1 * projectionSpeed)

			task.wait(0.2 / projectionSpeed)

		end

	end)

	task.spawn(function()

		repeat

			task.wait(1.1)

			projectionSpeed = math.clamp(projectionSpeed * 1.11, 1, maxProectSpeed)

		until holdingSkill1 == false

	end)

	repeat

		task.wait()

	until holdingSkill1 == false

	char.state.stun.Value = false

	if bv then

		bv:Destroy()

	end

	runAnim:Stop()

end

local function skill_2()

	local char = game.Players.LocalPlayer.Character

	local plr = game.Players.LocalPlayer

	local remote = game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable")

	local runService = game:GetService("RunService")

	if char.state.stun.Value == true or plr.PlayerGui.Hotbar.Backpack.Hotbar.skill2.Cooldown.Visible == true then

		return

	end

	local sucess = false

	for i = 1, 50 do

		if isAnimationPlayingById(char.Humanoid, "rbxassetid://88690614253524") then

			sucess = true

			break

		end

		task.wait(0.02)

	end

	if not sucess then return end

	local panelPos  = char.HumanoidRootPart.CFrame * CFrame.new(0, 0, -2.5)

	local newAnim:AnimationTrack = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.reo.CrossElastico.elasticouser)

	newAnim.Priority = Enum.AnimationPriority.Action2

	newAnim:Play()

	newAnim:AdjustSpeed(1.2)

	local voice = newSFX(plr.Character.HumanoidRootPart, "rbxassetid://92159929258513", 3)

	voice.TimePosition = 1

	voice:Play()

	local glasspanel = Instance.new("Part")

	glasspanel.Name = "glasspanel"

	glasspanel.Size = Vector3.new(4, 6, 0.2)

	glasspanel.Material = Enum.Material.Glass

	glasspanel.Transparency = 0.5

	glasspanel.CanCollide = false

	glasspanel.Anchored = true

	glasspanel.CFrame = panelPos

	glasspanel.Parent = game.Workspace

	task.wait(1.8)

	local breakSFX = Instance.new("Sound")

	breakSFX.SoundId = "rbxassetid://131525527200402"

	breakSFX.Volume = 5

	breakSFX.Parent = glasspanel

	breakSFX:Play()

	game.Debris:AddItem(breakSFX, 5)

	glasspanel.Transparency = 1

	task.delay(5, function()

		glasspanel:Destroy()

	end)

end

--

-- Input began

game.UserInputService.InputBegan:Connect(function(input, bg)

	if bg or stoppeded == true then return end

	if stoppeded then return end

	if input.KeyCode == Enum.KeyCode.One then

		if not holdingSkill1 then

			holdingSkill1 = true

			skill_1()

		end

	elseif input.KeyCode == Enum.KeyCode.Two then

		skill_2()

	elseif input.KeyCode == Enum.KeyCode.F4 then

		print("stopped")

		stoppeded = true

	end

end)

game:GetService("ReplicatedStorage").workspace.roundstart.Changed:Connect(function()

	if stoppeded == true then return end

	if game:GetService("ReplicatedStorage").workspace.roundstart.Value == true then

		local root:Part = plr.Character.HumanoidRootPart

		task.wait(0.03)

		local last = root.CFrame

		plr.Character.Humanoid.AutoRotate = false

		local camCon = nil

		camCon = game["Run Service"].RenderStepped:Connect(function()

			plr.Character.Humanoid.CameraOffset = plr.Character.Head.Position - (plr.Character.HumanoidRootPart.Position)

		end)

		task.delay(0.5, function()

			local sfx = newSFX(plr.Character.Head, "rbxassetid://137207936287355", 1)

			sfx:Play()

			voicelineGui("How cruel. Do you have no heart?")

		end)

		local walkAnim = plr.Character.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.KJ["Off Ball Flow"].User)

		walkAnim:Play(0)

		walkAnim:AdjustSpeed(0.5)

		root.CFrame = CFrame.new(last.Position + Vector3.new(0, 0, -6))

		task.wait(2.2)

		walkAnim:Stop(0)

		root.CFrame = CFrame.new(last.Position + Vector3.new(0, 0, -17))

		local anim:AnimationTrack = plr.Character.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.KJ["Just Passing By"].User)

		anim.TimePosition = 10

		anim:Play(0)

		anim:AdjustSpeed(0.1)

		task.wait(2)

		camCon:Disconnect()

		anim:Stop(0)

		plr.Character.Humanoid.AutoRotate = true

		root.CFrame = last

	end

end)

-- Input ended

game.UserInputService.InputEnded:Connect(function(input, bg)

	if bg or stoppeded == true or holdingSkill1 == false then return end

	if input.KeyCode == Enum.KeyCode.One then

		holdingSkill1 = false

		BodyVelocity(plr.Character.HumanoidRootPart, 0, 0.01)

		if projectionSpeed > 1.6 and hasball() then

			local sfxx = newSFX(plr.Character.HumanoidRootPart, "rbxassetid://84227795830849", 4)

			sfxx:Play()

			local anim:AnimationTrack = plr.Character.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.kaiser.skill4hit)

			anim:Play()

			voicelineGui("THE HEAD OF THE CLAN, IS ME!")

			projectionSpeed = 1

			BodyVelocity(plr.Character.HumanoidRootPart, 100, 1)

			task.delay(1.2, function()

				game.TweenService:Create(sfxx, TweenInfo.new(0.7), {Volume = 0}):Play()

			end)

			task.delay(0.55, function()

				anim:AdjustSpeed(0)

				sfxx:Pause()

				task.spawn(function()

					hasball().Transparency = 1

					local glasspanel = Instance.new("Part")

					glasspanel.Name = "glasspanel"

					glasspanel.Size = Vector3.new(3.5, 3.5, 0.2)

					glasspanel.Material = Enum.Material.Glass

					glasspanel.Transparency = 0.5

					glasspanel.CanCollide = false

					glasspanel.Anchored = true

					glasspanel.CFrame = hasball().CFrame

					glasspanel.Parent = game.Workspace

					local decal1 = Instance.new("Decal")

					decal1.Texture = "rbxassetid://114098576984914"

					decal1.Face = "Front"

					decal1.Parent = glasspanel

					local decal2 = Instance.new("Decal")

					decal2.Texture = "rbxassetid://114098576984914"

					decal2.Face = "Back"

					decal2.Parent = glasspanel

					task.wait(0.13)

					hasball().Transparency = 0

					local breakSFX = Instance.new("Sound")

					breakSFX.SoundId = "rbxassetid://131525527200402"

					breakSFX.Volume = 4

					breakSFX.Parent = glasspanel

					breakSFX:Play()

					game.Debris:AddItem(breakSFX, 5)

					glasspanel.Transparency = 1

					decal1:Destroy()

					decal2:Destroy()

					task.delay(5, function()

						glasspanel:Destroy()

					end)

				end)

				local clink = sfx(game:GetService("ReplicatedStorage").Resources.sae.startup, plr.Character.HumanoidRootPart)

				clink.Volume = 3

				game.Workspace.CurrentCamera.FieldOfView = 60

				BodyVelocity(plr.Character.HumanoidRootPart, 0, 0.13)

				task.wait(0.13)

				if plr.Character:FindFirstChild("ProjectionCD") then

					task.delay(0.3, function()

						plr.Character:FindFirstChild("ProjectionCD"):Destroy()

					end)

				end

				game.Workspace.CurrentCamera.FieldOfView = 40

				game.TweenService:Create(game.Workspace.CurrentCamera, TweenInfo.new(0.07), {FieldOfView = 70}):Play()

				BodyVelocity(plr.Character.HumanoidRootPart, 30, 0.6)

				sfxx:Resume()

				anim:AdjustSpeed(1)

				local args = {

					buffer.fromstring(buffers["base"]),

					{

						{

							"kick",

							100,

							false,

							plr.Character.HumanoidRootPart.CFrame.LookVector + Vector3.new(0, 0.007, 0) * 50

						}

					}

				}

				game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable"):FireServer(unpack(args))

			end)

		else

			if plr.Character:FindFirstChild("ProjectionCD") then

				task.delay(1, function()

					plr.Character:FindFirstChild("ProjectionCD"):Destroy()

				end)

			end

		end

	end

end)

--

local function load(char)

	if stoppeded == false then

		repeat

			task.wait()

		until plr.Team ~= game.Teams.lobby

		task.wait(0.1)

		local root = char.HumanoidRootPart

		local hotbar = plr.PlayerGui.Hotbar

		--mobile

		hotbar.Backpack.Hotbar.skill1.Base.MouseButton1Down:Connect(function()

			skill_1()

		end)

		hotbar.Backpack.Hotbar.skill2.Base.MouseButton1Down:Connect(function()

			skill_2()

		end)

		--

		hotbar.Backpack.Hotbar.skill1.Base.Reuse.Text = "Hold"

		hotbar.Backpack.Hotbar.skill2.Base.Reuse.Text = "Counter"

		local char = game.Players.LocalPlayer.Character

		hotbar.Backpack.Hotbar.skill1.Base.ToolName.Text = "Projection 1x"

		hotbar.Backpack.Hotbar.skill2.Base.ToolName.Text = "Glass Panel"

	end

end

--

load(plr.Character)

plr.CharacterAdded:Connect(function(char)

	task.wait(1)

	load(char)

end)

game.StarterGui:SetCore("SendNotification", {

	Title = "Moveset",

	Text = "Noaya moveset has been loaded",

	Duration = 5,

	Button1 = "goated",

})
