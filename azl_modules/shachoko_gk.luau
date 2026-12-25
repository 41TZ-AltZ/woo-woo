local plr = game.Players.LocalPlayer

local remote = game:GetService("ReplicatedStorage"):WaitForChild("ByteNetReliable")

local cam = game.workspace.CurrentCamera



local doing = false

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

if game.Workspace:GetAttribute("loadedShachoko") then

	return

end

game.Workspace:SetAttribute("loadedShachoko", true)

local function gagamaruShachihoko(arg1)

	-- upvalues (readonly)

	local Lighting_upvr              = game.Lighting

	local ReplicatedStorage_upvr     = game.ReplicatedStorage

	local SoundService_upvr          = game.SoundService

	local RunService_upvr            = game["Run Service"]

	local TweenService_upvr          = game.TweenService

	local Brightness_upvr            = Brightness_upvr

	local Brightness_upvr = Lighting_upvr.Brightness

	local Ambient_upvr = Lighting_upvr.Ambient

	local Threshold_upvr = Lighting_upvr.Bloom.Threshold

	local ExposureCompensation_upvr = Lighting_upvr.ExposureCompensation

	-- root

	local HumanoidRootPart_6 = arg1.HumanoidRootPart or arg1.PrimaryPart

	-- lighting changes

	Lighting_upvr.Brightness = 2

	Lighting_upvr.Ambient = Color3.fromRGB(157, 181, 248)

	Lighting_upvr.ExposureCompensation = 1

	Lighting_upvr.Bloom.Threshold = 2.627

	local ColorCorrectionEffect_upvr = Instance.new("ColorCorrectionEffect")

	ColorCorrectionEffect_upvr.Parent = Lighting_upvr

	ColorCorrectionEffect_upvr.Contrast = 0.55

	ColorCorrectionEffect_upvr.Saturation = -0.4

	-- depth of field

	local clone_13_upvr = ReplicatedStorage_upvr.Resources.DepthOfField:Clone()

	clone_13_upvr.Parent = Lighting_upvr

	clone_13_upvr.FarIntensity = 1

	-- effects + audio

	local clone_15_upvr = ReplicatedStorage_upvr.Resources.gagamaru.shaEffect:Clone()

	clone_15_upvr:PivotTo(HumanoidRootPart_6.CFrame)

	clone_15_upvr.Parent = arg1

	-- cam effect clone

	local clone_16_upvr = ReplicatedStorage_upvr.Resources.gagamaru.shajokoCam:Clone()

	clone_16_upvr.Parent = clone_15_upvr

	-- camera tracking loop disconnects itself properly

	local camConn

	camConn = RunService_upvr.PreRender:Connect(function()

		if not clone_16_upvr:IsDescendantOf(game) then

			camConn:Disconnect()

		else

			clone_16_upvr.CFrame = workspace.CurrentCamera.CFrame

		end

	end)

	-- body effect clones

	local clone_6_upvr = ReplicatedStorage_upvr.Resources.gagamaru.shajokoball:Clone()

	clone_6_upvr.Weld.Part0 = arg1:FindFirstChild("Ball")

	clone_6_upvr.Parent = clone_15_upvr

	local clone_12_upvr = ReplicatedStorage_upvr.Resources.gagamaru.shajokoHead:Clone()

	clone_12_upvr.Weld.Part0 = arg1.Head

	clone_12_upvr.Parent = clone_15_upvr

	local clone_7_upvr = ReplicatedStorage_upvr.Resources.gagamaru.shajokuArm:Clone()

	clone_7_upvr.Weld.Part0 = arg1["Left Arm"]

	clone_7_upvr.Parent = clone_15_upvr

	-- enable head particles

	for _, v in ipairs(clone_12_upvr:QueryDescendants("Instance")) do

		if v:IsA("ParticleEmitter") then

			v.Enabled = true

		end

	end

	-- flames on, hand particles off

	task.spawn(function()

		for _, v in ipairs(clone_15_upvr.gagamaruflames:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = true end

		end

		for _, v in ipairs(clone_15_upvr.parthand:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = false end

		end

	end)

	-- timed effects ------------------------------------------

	task.delay(3.25, function()

		for _, v in ipairs(clone_12_upvr:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = false end

		end

	end)

	task.delay(3.6, function()

		for _, v in ipairs(clone_15_upvr.gagamaruflames:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = false end

		end

		for _, v in ipairs(clone_15_upvr.parthand:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = true end

		end

	end)

	task.delay(3.65, function()

		for _, v in ipairs(clone_7_upvr:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = true end

		end

		for _, v in ipairs(clone_16_upvr.Attachment:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = true end

		end

	end)

	task.delay(5.167, function()

		for _ = 1, 3 do

			for _, v in ipairs(clone_6_upvr.Attachment:QueryDescendants("Instance")) do

				if v:IsA("ParticleEmitter") then

					v:Emit(v:GetAttribute("EmitCount"))

				end

			end

			task.wait(0.15)

		end

	end)

	task.delay(5.233, function()

		for _, v in ipairs(clone_7_upvr:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then

				TweenService_upvr:Create(v, TweenInfo.new(0.55), {TimeScale = 0.05}):Play()

			end

		end

		for _, v in ipairs(clone_16_upvr.Attachment:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then

				v.Enabled = false

			end

		end

	end)

	task.delay(5.3, function()

		for _, v in ipairs(clone_15_upvr.parthand:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = false end

		end

	end)

	task.delay(6.233, function()

		clone_7_upvr:Destroy()

	end)

	task.delay(6.35, function()

		for _, v in ipairs(clone_15_upvr.groundslaphand:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then

				v:Emit(v:GetAttribute("EmitCount"))

			end

		end

	end)

	task.delay(6.35, function()

		for _, v in ipairs(clone_15_upvr.groundslaphand:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then

				v:Emit(v:GetAttribute("EmitCount"))

			end

		end

	end)

	task.delay(7.95, function()

		for _, v in ipairs(clone_16_upvr.Attachment:QueryDescendants("Instance")) do

			if v:IsA("ParticleEmitter") then v.Enabled = true end

		end

		for _, v in ipairs(clone_6_upvr.impactboom:QueryDescendants("ParticleEmitter")) do

			if v:IsA("ParticleEmitter") then

				v:Emit(v:GetAttribute("EmitCount"))

			end

		end

	end)

	-- restore lighting

	local Atmosphere_upvr = Lighting_upvr.Atmosphere

	task.delay(10.767, function()

		clone_13_upvr:Destroy()

		Lighting_upvr.Brightness = Brightness_upvr

		Lighting_upvr.Bloom.Threshold = Threshold_upvr

		Lighting_upvr.ExposureCompensation = ExposureCompensation_upvr

		Lighting_upvr.Ambient = Ambient_upvr

		if ColorCorrectionEffect_upvr then

			ColorCorrectionEffect_upvr:Destroy()

		end

		clone_15_upvr:Destroy()

	end)

end

local function cutscene(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)

	-- Upvalues:

	-- Players_upvr, actionUtil_upvr, CurrentCamera_upvr, ReplicatedStorage_upvr, RunService_upvr

	local Players_upvr           = game:GetService("Players")

	local CurrentCamera_upvr     = workspace.CurrentCamera

	local ReplicatedStorage_upvr = game:GetService("ReplicatedStorage")

	local RunService_upvr        = game:GetService("RunService")

	local parent = arg1.Parent

	local character = Players_upvr.LocalPlayer.Character

	-- Keep original "no-op" sanity check structure

	if not character:FindFirstChildOfClass("Humanoid").RootPart and not character.PrimaryPart then

		-- intentionally empty to match original behavior

	end

	-- Connections list for cleanup

	local connections = {}

	-- Default C0 (preserve original fallback behavior)

	local weldC0 = CFrame.new(Vector3.new(0, 0, 0))

	-- Clone camera rig and attach it

	local camClone = ReplicatedStorage_upvr.Resources.Cam:Clone()

	camClone.Parent = arg1

	camClone.Cam.Part0 = arg1

	camClone.Cam.C0 = weldC0

	-- Force scriptable camera mode

	CurrentCamera_upvr.CameraType = Enum.CameraType.Scriptable

	-- Optional FOV keyframe folder: update FOV on PreRender

	if arg4 then

		local t = 0

		table.insert(connections, RunService_upvr.PreRender:Connect(function(dt)

			t += dt * 60

			local step = arg4:FindFirstChild( tonumber(math.ceil(t)) )

			if step then

				CurrentCamera_upvr.FieldOfView = step.Value

			end

		end))

	end

	-- Cleanup closure

	local destroyed = false

	local originalCameraCFrame = CurrentCamera_upvr.CFrame

	local function destroy()

		if destroyed then return end

		destroyed = true

		camClone:Destroy()

		-- Only restore camera when arg8 is falsy (preserves original conditional)

		if not arg8 then

			CurrentCamera_upvr.FieldOfView = 70

			CurrentCamera_upvr.CameraType = Enum.CameraType.Custom

			CurrentCamera_upvr.CFrame = originalCameraCFrame

		end

		for _, con in connections do

			con:Disconnect()

		end

		table.clear(connections)

	end

	-- Auto-destroy if arg6 (an instance) is removed from ancestry

	if arg6 then

		table.insert(connections, arg6.AncestryChanged:Once(destroy))

	end

	-- Timing guard values (preserved)

	local startTick = tick()

	local endTime = workspace:GetServerTimeNow() + 1

	-- Camera follow/update on RenderStepped (preserved weird logic)

	table.insert(connections, RunService_upvr.RenderStepped:Connect(function(dt)

		-- NOTE: preserve the original branching and exponent math exactly

		local flag

		if not flag then

			flag = CurrentCamera_upvr

			flag.CFrame = camClone.CFrame

		else

			if 1 >= tick() - startTick then

				flag = false

			else

				flag = true

			end

			local targetCF = camClone.CFrame

			if endTime <= workspace:GetServerTimeNow() then

				CurrentCamera_upvr.CFrame = targetCF

				return

			end

			CurrentCamera_upvr.CFrame = CurrentCamera_upvr.CFrame:lerp(targetCF, 1 - 9e-07 ^ dt)

		end

	end))

	-- Destroy after arg3 seconds

	task.delay(arg3, destroy)

	-- Optional attribute-based destroy trigger when character's "Cutscene" attribute becomes false

	if arg7 then

		table.insert(connections, character:GetAttributeChangedSignal("Cutscene"):Connect(function()

			if not character:GetAttribute("Cutscene") then

				task.spawn(destroy)

			end

		end))

	end

	-- Auto-destroy if the parent is removed from the hierarchy

	table.insert(connections, arg1.Parent.AncestryChanged:Once(destroy))

	-- Return the clone (same as original)

	return camClone

end

local function doAnim(char)

	if doing == true then return end

	doing = true

	local root = char.HumanoidRootPart

	local hum = char.Humanoid

	gagamaruShachihoko(char)

	cutscene(root, nil, 10.767, game:GetService("ReplicatedStorage").Resources.gagamaru.shachihokoFOV)

	cam.CameraType = Enum.CameraType.Scriptable

	local con = game["Run Service"].RenderStepped:Connect(function()

		if root:FindFirstChildOfClass("BodyVelocity") then

			root:FindFirstChildOfClass("BodyVelocity"):Destroy()

		end

		hum.WalkSpeed = 0

		hum.JumpHeight = 0

		char.state.stun.Value = true

	end)

	local anim = hum:LoadAnimation(game:GetService("ReplicatedStorage").Resources.gagamaru.shachihoko)

	anim:Play()

	task.delay(0.2, function()

		remote:FireServer(buffer.fromstring(buffers["base"]), { { "kick", 0, false, vector.create(0, 0, 0) } })

	end)

	game:GetService("ReplicatedStorage").Resources.gagamaru.shajoko:Play()

	task.delay(5.7, function()

		remote:FireServer(buffer.fromstring(buffers["base"]), { { "kick", 0, false, vector.create(0, 0, 0) } })

	end)

	task.delay(10.5, function()

		con:Disconnect()

		cam.CameraType = Enum.CameraType.Custom

		hum.WalkSpeed = 14

		hum.JumpHeight = 50

		char.state.stun.Value = false

		remote:FireServer(buffer.fromstring(buffers["base"]), { { "kick", 100, false, root.CFrame.LookVector + Vector3.new(0, 0.02, 0) * 50 } })

	end)

	task.delay(12, function()

		doing = false

	end)

end

print("ran NEL gagamaru")

game.StarterGui:SetCore("SendNotification", {

	Title = "NEL Gagamaru",

	Text = "Use GK (auto does shachihoko cutscene)",

	Duration = 2

})

while task.wait() do

	local ball = plr.Character:FindFirstChild("Ball")

	pcall(function()

		remote:FireServer(buffer.fromstring(buffers["grabball"]))

	end)

	if ball and doing == false then

		local root = plr.Character:FindFirstChild("HumanoidRootPart")

		if root then

			if (root.Position - workspace.map.Agoal.Position).Magnitude <= 70 or (root.Position - workspace.map.Bgoal.Position).Magnitude <= 70 then

				doAnim(plr.Character)

			end

		end

	end

end
