local TweenService = game:GetService("TweenService")

local Lighting = game:GetService("Lighting")

local SoundService = game:GetService("SoundService")

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Players = game:GetService("Players")

local plr = Players.LocalPlayer

local PlayerGui = plr:WaitForChild("PlayerGui")

local cam = game.Workspace.CurrentCamera

local grass = workspace.map.map.sanam.main

if not grass:GetAttribute("LOADED_ALREADY") then

	local timee = "1:30"

	if game.PlaceId == 85946466968831 then

		timee = "4:30"

	end

	game.StarterGui:SetCore("SendNotification", {

		Title = "Metavision Tutorial",

		Text = "You can use it when the timer goes under " .. timee,

		Duration = 5,

		Button1 = "ok",

	})

	grass:SetAttribute("LOADED_ALREADY", true)

else

	game.StarterGui:SetCore("SendNotification", {

		Title = "Metavision",

		Text = "You already have meta vision ran",

		Duration = 5,

		Button1 = "ok",

	})

	return

end

local startTime = 90

if game.PlaceId == 85946466968831 then

	startTime = 270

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

local function OvertimeNELSagi(character)

	--// Creates a Weld between two parts

	local function CreateWeld(part0, part1, c0, c1)

		-- Validate optional CFrames

		c0 = typeof(c0) == "CFrame" and c0 or CFrame.new()

		c1 = typeof(c1) == "CFrame" and c1 or CFrame.new()

		local weld = Instance.new("Weld")

		weld.Name = string.format("%s > %s", part0.Name, part1.Name)

		weld.Part0 = part0

		weld.Part1 = part1

		weld.C0 = c0

		weld.C1 = c1

		weld.Parent = part0

		return weld

	end

	--// Creates a Motor6D between two parts

	local function CreateMotor6D(part0, part1, c0, c1, name, parent)

		c0 = typeof(c0) == "CFrame" and c0 or CFrame.new()

		c1 = typeof(c1) == "CFrame" and c1 or CFrame.new()

		local motor = Instance.new("Motor6D")

		motor.Name = name or "Joint"

		motor.Part0 = part0

		motor.Part1 = part1

		motor.C0 = c0

		motor.C1 = c1

		motor.Parent = parent or part0

		return motor

	end

	--// Reattaches welds + fixes jersey names/numbers + optional recolor

	local function GroupWeld(character, rigModel)

		if not character or not rigModel then return end

		local player = game:GetService("Players"):GetPlayerFromCharacter(character)

		local existingNames = {}

		-- collect all BasePart names from character

		for _, v in ipairs(character:GetChildren()) do

			if v:IsA("BasePart") then

				table.insert(existingNames, v.Name)

			end

		end

		for _, obj in ipairs(rigModel:QueryDescendants("Instance")) do

			-- Reconnect welds if names match

			if obj:IsA("Weld") then

				if table.find(existingNames, obj.Name) then

					obj.Part1 = character:FindFirstChild(obj.Name)

				end

				-- Jersey name/number fixes

			elseif obj:IsA("TextLabel") and player then

				local data = player:FindFirstChild("Data")

				if data then

					local nameValue = data:FindFirstChild("JerseyName")

					local numberValue = data:FindFirstChild("JerseyNumber")

					local jerseyName = (nameValue and nameValue.Value ~= "" and nameValue.Value ~= "None")

						and nameValue.Value

						or character.Name

					if obj.Name == "ShirtName" then

						obj.Text = jerseyName

					elseif obj.Name == "Number" then

						obj.Text = numberValue and numberValue.Value or ""

					end

				end

				-- Recolor rig parts if needed (if you want)

			elseif obj:IsA("BasePart") then

				-- You can put recoloring logic here if desired.

				-- Was broken in decompiler output so I left it clean.

			end

		end

	end

	local trove_upvr

	do

		-- trove implementation (keeps original upvalues / behavior)

		local newproxy_result1_upvr = newproxy()

		local newproxy_result1_upvr_2 = newproxy()

		local table_freeze_result1_upvr = table.freeze({"Destroy", "Disconnect", "destroy", "disconnect"})

		local function GetObjectCleanupFunction_upvr(arg1, arg2)

			local typeof_result1 = typeof(arg1)

			if typeof_result1 == "function" then

				return newproxy_result1_upvr

			end

			if typeof_result1 == "thread" then

				return newproxy_result1_upvr_2

			end

			if arg2 then

				return arg2

			end

			if typeof_result1 == "Instance" then

				return "Destroy"

			end

			if typeof_result1 == "RBXScriptConnection" then

				return "Disconnect"

			end

			if typeof_result1 == "table" then

				for _, v in table_freeze_result1_upvr do

					if typeof(arg1[v]) == "function" then

						return v

					end

				end

			end

		end

		local function _(arg1) -- AssertPromiseLike (kept for parity, not used directly)

			if typeof(arg1) ~= "table" or typeof(arg1.getStatus) ~= "function" or typeof(arg1.finally) ~= "function" or typeof(arg1.cancel) ~= "function" then

				error("did not receive a promise as an argument", 3)

			end

		end

		local function TroveWarn_upvr(arg1)

			warn(("[TROVE]: %s"):format(debug.traceback(arg1)))

		end

		local tbl_upvr = {}

		tbl_upvr.__index = tbl_upvr

		function tbl_upvr.new()

			local self = setmetatable({}, tbl_upvr)

			self._objects = {}

			self._cleaning = false

			return self

		end

		function tbl_upvr.Add(self, object, cleanupFn)

			if self._cleaning then

				error("cannot call trove:Add() while cleaning", 2)

			end

			local tbl = {}

			tbl[1] = object

			tbl[2] = GetObjectCleanupFunction_upvr(object, cleanupFn)

			table.insert(self._objects, tbl)

			return object

		end

		function tbl_upvr.Clone(self, model)

			if self._cleaning then

				error("cannot call trove:Clone() while cleaning", 2)

			end

			return self:Add(model:Clone())

		end

		function tbl_upvr.Construct(self, ctor, ...)

			if self._cleaning then

				error("Cannot call trove:Construct() while cleaning", 2)

			end

			local result

			local t = type(ctor)

			if t == "table" then

				result = ctor.new(...)

			elseif t == "function" then

				result = ctor(...)

			end

			return self:Add(result)

		end

		function tbl_upvr.Connect(self, event, callback)

			if self._cleaning then

				error("Cannot call trove:Connect() while cleaning", 2)

			end

			return self:Add(event:Connect(callback))

		end

		local RunService_upvr = game:GetService("RunService")

		function tbl_upvr.BindToRenderStep(self, name, priority, callback)

			if self._cleaning then

				error("cannot call trove:BindToRenderStep() while cleaning", 2)

			end

			RunService_upvr:BindToRenderStep(name, priority, callback)

			self:Add(function()

				RunService_upvr:UnbindFromRenderStep(name)

			end)

		end

		function tbl_upvr.AddPromise(self, promise)

			if self._cleaning then

				error("cannot call trove:AddPromise() while cleaning", 2)

			end

			if typeof(promise) ~= "table" or typeof(promise.getStatus) ~= "function" or typeof(promise.finally) ~= "function" or typeof(promise.cancel) ~= "function" then

				error("did not receive a promise as an argument", 3)

			end

			if promise:getStatus() == "Started" then

				promise:finally(function()

					if self._cleaning then

						-- already cleaning; ignore

					else

						self:_findAndRemoveFromObjects(promise, false)

					end

				end)

				self:Add(promise, "cancel")

			end

			return promise

		end

		function tbl_upvr.Remove(self, obj)

			if self._cleaning then

				error("cannot call trove:Remove() while cleaning", 2)

			end

			return self:_findAndRemoveFromObjects(obj, true)

		end

		function tbl_upvr.Extend(self)

			if self._cleaning then

				error("cannot call trove:Extend() while cleaning", 2)

			end

			return self:Construct(tbl_upvr)

		end

		function tbl_upvr.Clean(self)

			if not self._cleaning then

				self._cleaning = true

				for _, v in ipairs(self._objects) do

					self:_cleanupObject(v[1], v[2])

				end

				table.clear(self._objects)

				self._cleaning = false

			end

		end

		function tbl_upvr.WrapClean(self)

			return function()

				self:Clean()

			end

		end

		function tbl_upvr._findAndRemoveFromObjects(self, target, doCleanup)

			local _objects = self._objects

			for i, v in _objects do

				if v[1] == target then

					local len = #_objects

					_objects[i] = _objects[len]

					_objects[len] = nil

					if doCleanup then

						self:_cleanupObject(v[1], v[2])

					end

					return true

				end

			end

			return false

		end

		function tbl_upvr._cleanupObject(self, obj, fn)

			if fn == newproxy_result1_upvr then

				xpcall(obj, TroveWarn_upvr)

			else

				if fn == newproxy_result1_upvr_2 then

					pcall(task.cancel, obj)

					return

				end

				obj[fn](obj)

			end

		end

		function tbl_upvr.AttachToInstance(self, inst)

			if self._cleaning then

				error("cannot call trove:AttachToInstance() while cleaning", 2)

			elseif not inst:IsDescendantOf(game) then

				error("instance is not a descendant of the game hierarchy", 2)

			end

			return self:Add(inst.AncestryChanged:Once(function()

				self:Destroy()

			end))

		end

		function tbl_upvr.Destroy(self)

			self:Clean()

		end

		trove_upvr = { new = tbl_upvr.new }

	end

	-- End Trove implementation ------------------------

	local function cutsceneHumanoidCamera(arg1, animation, fovSequence, arg4, destroySignal, weldC0)

		local CurrentCamera_upvr = game.Workspace.CurrentCamera

		local character = game.Players.LocalPlayer.Character

		-- Connections table for cleanup

		local connections = {}

		-- Clone camera rig

		local rig = game:GetService("ReplicatedStorage").Resources.blenderCam:Clone()

		rig.Parent = arg1

		-- Attach rig to target

		rig.RootPart.Weld.Part0 = arg1

		rig.RootPart.Weld.C0 = weldC0 or rig.RootPart.Weld.C0

		-- Play animation

		local track = rig.AnimationController:LoadAnimation(animation)

		track:Play(0)

		-- Make camera scriptable

		CurrentCamera_upvr.CameraType = Enum.CameraType.Scriptable

		-- FOV TWEEN SEQUENCE

		if fovSequence then

			local timeCounter = 0

			table.insert(connections,

				game["Run Service"].PreRender:Connect(function(dt)

					timeCounter += dt * 60

					local key = math.ceil(timeCounter)

					local found = fovSequence:FindFirstChild(tostring(key))

					if found then

						CurrentCamera_upvr.FieldOfView = found.Value

					end

				end)

			)

		end

		-- DESTROY FUNCTION

		local destroyed = false

		local originalCamCFrame = CurrentCamera_upvr.CFrame

		local function destroy()

			if destroyed then return end

			destroyed = true

			if rig and rig.Parent then

				rig:Destroy()

			end

			CurrentCamera_upvr.FieldOfView = 70

			CurrentCamera_upvr.CameraType = Enum.CameraType.Custom

			CurrentCamera_upvr.CFrame = originalCamCFrame

			for _, conn in connections do

				if conn and typeof(conn.Disconnect) == "function" then

					conn:Disconnect()

				end

			end

			table.clear(connections)

		end

		-- Destroy if the provided signal leaves the world

		if destroySignal then

			table.insert(connections, destroySignal.AncestryChanged:Once(destroy))

		end

		-- CAMERA FOLLOW / LERP LOGIC

		local startTick = tick()

		local snapTime = workspace:GetServerTimeNow() + 1

		table.insert(connections,

			game["Run Service"].RenderStepped:Connect(function(dt)

				local elapsedCheck = (tick() - startTick) >= 1

				local torsoCF = rig.CamPart.CFrame

				-- Snap instantly after serverTime passes

				if workspace:GetServerTimeNow() >= snapTime then

					CurrentCamera_upvr.CFrame = torsoCF

					return

				end

				-- Quaternion lerp fallback (from decompiled weirdness)

				local lerpAlpha = 1 - math.pow(9e-07, dt)

				CurrentCamera_upvr.CFrame = CurrentCamera_upvr.CFrame:lerp(torsoCF, lerpAlpha)

			end)

		)

		-- Clean up when animation ends

		table.insert(connections, track.Stopped:Once(destroy))

		-- Clean up when parent model is removed

		table.insert(connections, arg1.Parent.AncestryChanged:Once(destroy))

		return rig, destroy

	end

	local function luckyisagiflow(char, arg2)

		local hrp = char.HumanoidRootPart or char.PrimaryPart

		if not hrp then return end

		local ReplicatedStorage_upvr = game.ReplicatedStorage

		local PlayerGui_upvr = game.Players.LocalPlayer.PlayerGui

		local Lighting_upvr = game.Lighting

		local TweenService_upvr = game.TweenService

		local CurrentCamera_upvr = game.Workspace.CurrentCamera

		Lighting_upvr.Brightness = 2

		-- Clone main effect

		local ogC = hrp.CFrame

		local fx = ReplicatedStorage_upvr.Resources.nelisagi["1%AllEff"]:Clone()

		fx:PivotTo(ogC * CFrame.new(0, 30.1, 0))

		fx.Parent = workspace

		task.delay(1, function()

			hrp.Anchored = true

			fx:PivotTo(ogC * CFrame.new(0, 30.1, 0))

		end)

		task.delay(2, function()

			fx:PivotTo(hrp.CFrame * CFrame.new(0, 0.1, 0))

		end)

		hrp.CFrame = ogC * CFrame.new(0, 30, 0)

		local fakeGrass = workspace.map.map.sanam.main:Clone()

		fakeGrass.CFrame = fakeGrass.CFrame * CFrame.new(0, 30, 0)

		fakeGrass.Parent = game.Workspace

		for _, d in ipairs(fx:QueryDescendants("Instance")) do

			if d:IsA("ParticleEmitter") or d:IsA("Beam") then

				d.Enabled = false

			end

		end

		-- Glow UI

		local glow = ReplicatedStorage_upvr.Resources.glowscreen:Clone()

		glow.Parent = PlayerGui_upvr

		glow.ImageLabel2.ImageTransparency = 0

		glow.ImageLabel2.ImageColor3 = Color3.new(0,0,0)

		-- Depth of field

		local dof = ReplicatedStorage_upvr.Resources.DepthOfField:Clone()

		dof.Parent = Lighting_upvr

		dof.FarIntensity = 0

		TweenService_upvr:Create(

			dof,

			TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),

			{ FarIntensity = 1 }

		):Play()

		cutsceneHumanoidCamera(hrp, game:GetService("ReplicatedStorage").Resources.nelisagi["1%cam"], game:GetService("ReplicatedStorage").Resources.nelisagi["1%FOV"])

		local afibwefjiANim = char.Humanoid:LoadAnimation(game:GetService("ReplicatedStorage").Resources.nelisagi["1%user"])

		afibwefjiANim:Play(0)

		-- Animations

		fx["Metavision Eye"].AnimationController:LoadAnimation(ReplicatedStorage_upvr.Resources.nelisagi["1%eye"]):Play(0)

		fx.JJ.AnimationController:LoadAnimation(ReplicatedStorage_upvr.Resources.nelisagi["1%JJ"]):Play(0)

		-- SFX

		ReplicatedStorage_upvr.Resources.nelisagi["isagi 1 percent flow sfx"]:Play()

		-- Color correction

		local colorCorrect = Instance.new("ColorCorrectionEffect")

		colorCorrect.Parent = Lighting_upvr

		-- Collect camera attachments

		local camAttachments = {}

		for _, obj in ipairs(CurrentCamera_upvr:GetChildren()) do

			if obj:IsA("Attachment") then

				table.insert(camAttachments, obj)

			end

		end

		---------------------------------------------------------------------

		-- TIMED EFFECT SEQUENCE (unchanged from original)

		---------------------------------------------------------------------

		task.delay(1.65, function()

			for _, p in pairs(fx.Fx.JigsawFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					task.delay(p:GetAttribute("EmitDelay"), function()

						p:Emit(p:GetAttribute("EmitCount"))

					end)

				elseif p:IsA("Beam") or p:IsA("Trail") then

					p.Enabled = true

				end

			end

		end)

		task.delay(3.483, function()

			for _, a in ipairs(camAttachments) do

				a.Parent = ReplicatedStorage_upvr

			end

			for _, p in pairs(fx.Fx.JustSmokeFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = true

				end

			end

		end)

		task.delay(5.4, function()

			for _, p in pairs(fx.Fx.JigsawFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					task.delay(p:GetAttribute("EmitDelay"), function()

						p:Emit(p:GetAttribute("EmitCount"))

					end)

				elseif p:IsA("Beam") or p:IsA("Trail") then

					p.Enabled = true

				end

			end

		end)

		task.delay(8.233, function()

			for _, p in pairs(fx.Fx.JustSmokeFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") or p:IsA("Beam") then

					p.Enabled = false

				end

			end

			for _, p in pairs(fx.Fx.LightFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = true

				end

			end

		end)

		local savedMapTransparency = {}

		task.delay(9.5, function()

			dof.Enabled = false

			Lighting_upvr.Bloom.Enabled = false

			for _, part in ipairs(workspace.map.map:QueryDescendants("Instance")) do

				if part:IsA("BasePart") or part:IsA("Decal") or part:IsA("Texture") then

					savedMapTransparency[part] = part.Transparency

					part.Transparency = 1

				end

			end

			fx.Fx.Box.Transparency = 0

			for _, p in pairs(char:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = false

				end

			end

			for _, p in pairs(fx.Fx.LightFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = false

				end

			end

			for _, p in pairs(fx.Fx.BGBEAMS:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") or p:IsA("Beam") then

					p.Enabled = true

				end

			end

		end)

		task.delay(13.433, function()

			fx.Fx.Box1.Transparency = 0

			for _, p in pairs(char:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = true

				end

			end

			for _, p in pairs(fx.Fx.BGBEAMS:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = false

				end

			end

			for _, p in pairs(fx.Fx.EyeFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = true

				end

			end

			for _, b in pairs(fx.Fx.EyeFx:QueryDescendants("Instance")) do

				if b:IsA("Beam") then

					b.Enabled = true

				end

			end

		end)

		task.delay(13.583, function()

			for _, b in pairs(fx.Fx.BGBEAMS:QueryDescendants("Instance")) do

				if b:IsA("Beam") then

					b.Enabled = false

				end

			end

		end)

		task.delay(14.816, function()

			for _, p in pairs(fx.Fx.JustSmokeFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") or p:IsA("Beam") then

					p.Enabled = false

				end

			end

			for _, p in pairs(fx.Fx.MiniJigsawFx:QueryDescendants("Instance")) do

				if p:IsA("Beam") or p:IsA("ParticleEmitter") then

					p.Enabled = true

				end

			end

		end)

		local savedJJTransparency = {}

		task.delay(16.366, function()

			for part, old in pairs(savedJJTransparency) do

				part.Transparency = old

			end

			table.clear(savedJJTransparency)

			for _, p in pairs(fx.Fx.MiniJigsawFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					task.delay(p:GetAttribute("EmitDelay"), function()

						p:Emit(p:GetAttribute("EmitCount"))

					end)

				elseif p:IsA("Beam") or p:IsA("Trail") then

					p.Enabled = true

				end

			end

		end)

		task.delay(16.883, function()

			for _, p in pairs(fx.Fx.EyeFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then p.Enabled = false end

			end

			for _, p in pairs(fx.Fx.EyeFx:QueryDescendants("Instance")) do

				if p:IsA("Beam") then p.Enabled = false end

			end

		end)

		task.delay(19.066, function()

			fx.Fx.Box.Transparency = 1

			fx.Fx.Box1.Transparency = 1

			for _, a in ipairs(camAttachments) do

				a.Parent = CurrentCamera_upvr

			end

			dof.Enabled = true

			Lighting_upvr.Bloom.Enabled = true

			for part, old in pairs(savedMapTransparency) do

				part.Transparency = old

			end

			table.clear(savedMapTransparency)

			for _, p in pairs(fx.Fx.BGBEAMS.Part:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					p.Enabled = true

				end

			end

			for _, p in pairs(fx.Fx.JIGFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					task.delay(p:GetAttribute("EmitDelay"), function()

						p:Emit(p:GetAttribute("EmitCount"))

					end)

				elseif p:IsA("Beam") or p:IsA("Trail") then

					p.Enabled = true

				end

			end

		end)

		task.delay(19.066, function()

			for _, p in pairs(fx.Fx.MiniJigsawFx:QueryDescendants("Instance")) do

				if p:IsA("Beam") or p:IsA("ParticleEmitter") then

					p.Enabled = false

				end

			end

		end)

		task.delay(21.866, function()

			for _, p in pairs(fx.Fx.JIGFx:QueryDescendants("Instance")) do

				if p:IsA("Beam") or p:IsA("ParticleEmitter") then

					p.Enabled = false

				end

			end

		end)

		task.delay(21.867, function()

			Lighting_upvr.Bloom.Enabled = true

			dof:Destroy()

			colorCorrect:Destroy()

			glow:Destroy()

			fx:Destroy()

			Lighting_upvr.Brightness = 3

			hrp.CFrame = ogC

			fakeGrass:Destroy()

			afibwefjiANim:Stop(0)

			hrp.Anchored = false

		end)

		-- Side particle burst sequence

		task.spawn(function()

			for _, p in pairs(fx.Fx.TestRBGFx:QueryDescendants("Instance")) do

				if p:IsA("ParticleEmitter") then

					task.delay(p:GetAttribute("EmitDelay"), function()

						p:Emit(p:GetAttribute("EmitCount"))

					end)

				elseif p:IsA("Beam") or p:IsA("Trail") then

					p.Enabled = true

				end

			end

			for _, obj in ipairs(fx.JJ:QueryDescendants("Instance")) do

				if obj:IsA("BasePart") or obj:IsA("Decal") or obj:IsA("Texture") then

					savedJJTransparency[obj] = obj.Transparency

					obj.Transparency = 1

				end

			end

		end)

	end

	luckyisagiflow(game.Players.LocalPlayer.Character)

end

local function applyHeadInfo(selePlayer)

	task.delay(0.6, function()

		local seleChar = selePlayer.Character

		local ScreenGui = Instance.new("BillboardGui")

		local MainBar = Instance.new("Frame")

		local UICorner = Instance.new("UICorner")

		local Bar = Instance.new("Frame")

		local UICorner_2 = Instance.new("UICorner")

		local styleTXT = Instance.new("TextLabel")

		ScreenGui.Parent = selePlayer.Character.Head

		ScreenGui.Size = UDim2.new(4, 0,4, 0)

		ScreenGui.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)

		ScreenGui.LightInfluence = 0

		MainBar.Name = "MainBar"

		MainBar.Parent = ScreenGui

		MainBar.AnchorPoint = Vector2.new(0, 1)

		MainBar.BackgroundColor3 = Color3.fromRGB(26, 26, 26)

		MainBar.BorderColor3 = Color3.fromRGB(0, 0, 0)

		MainBar.BorderSizePixel = 0

		MainBar.Position = UDim2.new(0, 0, 0.7, 0)

		MainBar.Size = UDim2.new(1, 0, 0.2, 0)

		UICorner.CornerRadius = UDim.new(0.3, 0)

		UICorner.Parent = MainBar

		Bar.Name = "Bar"

		Bar.Parent = MainBar

		Bar.BackgroundColor3 = Color3.fromRGB(255, 23, 201)

		Bar.BorderColor3 = Color3.fromRGB(0, 0, 0)

		Bar.BorderSizePixel = 0

		Bar.Size = UDim2.new(0, 0, 1, 0)

		UICorner_2.CornerRadius = UDim.new(0.3, 0)

		UICorner_2.Parent = Bar

		styleTXT.Name = "styleTXT"

		styleTXT.Parent = ScreenGui

		styleTXT.AnchorPoint = Vector2.new(0, 1)

		styleTXT.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

		styleTXT.BackgroundTransparency = 1.000

		styleTXT.BorderColor3 = Color3.fromRGB(0, 0, 0)

		styleTXT.BorderSizePixel = 0

		styleTXT.Position = UDim2.new(0, 0, 1, 0)

		styleTXT.Size = UDim2.new(1, 0, 0.3, 0)

		styleTXT.Font = Enum.Font.Unknown

		styleTXT.Text = "SHIDOU"

		styleTXT.TextColor3 = Color3.fromRGB(255, 255, 255)

		styleTXT.TextScaled = true

		styleTXT.TextSize = 14

		styleTXT.TextStrokeTransparency = 0

		styleTXT.TextWrapped = true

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

		styleTXT.Text = string.upper(selePlayer:GetAttribute("style"))

		Bar.BackgroundColor3 = colors[selePlayer:GetAttribute("style")] or Color3.fromRGB(255, 255, 255)

		styleTXT.TextColor3 = colors[selePlayer:GetAttribute("style")] or Color3.fromRGB(255, 255, 255)

		local light = Instance.new("PointLight")

		light.Parent = seleChar.HumanoidRootPart

		task.spawn(function()

			seleChar.state.flow.Changed:Connect(function()

				Bar.Size = UDim2.new(seleChar.state.flow.Value / 100, 0, 1, 0)

			end)

			while task.wait(0.1) do

				if not grass:FindFirstChild("pizza_piece") then

					ScreenGui:Destroy()

					light:Destroy()

					return

				end

			end

		end)

	end)

end

local function start()

	if grass:FindFirstChild("pizza_piece") then return end

	local char = plr.Character

	local hum = char:WaitForChild("Humanoid")

	local root:Part = char:WaitForChild("HumanoidRootPart")

	local facingAtt1 = Instance.new("Attachment")

	local facingAtt2 = Instance.new("Attachment")

	local music = game:GetService("ReplicatedStorage").Resources.nelisagi["1%FlowTheme"]:Clone()

	music.Parent = game.SoundService

	music:Play()

	local surfaceGui = Instance.new("SurfaceGui")

	surfaceGui.Face = "Top"

	surfaceGui.Name = "pizza_piece"

	surfaceGui.Parent = grass

	OvertimeNELSagi(game.Players.LocalPlayer.Character)

	local sod = game["Run Service"].RenderStepped:Connect(function()

		hum.WalkSpeed = 0

		char.state.stun.Value = true

	end)

	if root:FindFirstChildWhichIsA("BodyVelocity") then

		root:FindFirstChildWhichIsA("BodyVelocity"):Destroy()

	end

	--cutscene finish

	task.wait(21)

	sod:Disconnect()

	char.state.stun.Value = false

	hum.WalkSpeed = 40

	--overhead

	task.spawn(function()

		for _, v in pairs(Players:GetPlayers()) do

			if v.Team ~= game.Teams.lobby and v.Name ~= plr.Name then

				applyHeadInfo(v)

			end

		end

	end)

	local attachment1 = Instance.new("Attachment")

	attachment1.Parent = char.HumanoidRootPart

	attachment1.Position = Vector3.new(0, 0.218, 0)

	local attachment2 = Instance.new("Attachment")

	attachment2.Parent = char.HumanoidRootPart

	attachment2.Position = Vector3.new(0, 0.218, -1000)

	local beam = Instance.new("Beam")

	beam.Parent = char.HumanoidRootPart

	beam.Texture = "rbxassetid://13832105797"

	beam.TextureMode = Enum.TextureMode.Wrap

	beam.TextureSpeed = 1

	beam.TextureLength = 30

	beam.Transparency = NumberSequence.new(0)

	beam.Width0 = 2

	beam.Width1 = 2

	beam.Segments = 100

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

		predics.Parent = game.Workspace

		local hum = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

		local gravity = -196.2

		local function drawPrediction()

			local CFBall = workspace.Terrain:FindFirstChild("Ball")

			local velocityValue = ReplicatedStorage:FindFirstChild("CFBall") and ReplicatedStorage.CFBall:FindFirstChild("velocity")

			local speedValue = ReplicatedStorage:FindFirstChild("CFBall") and ReplicatedStorage.CFBall:FindFirstChild("speed")

			if CFBall and velocityValue and speedValue and CFBall:IsA("BasePart") then

				local startPos = CFBall.Position

				local velocity = velocityValue.Value

				local speed = speedValue.Value

				local finalVelocity = velocity * speed

				local points = {}

				local stepSize = 0.1

				local maxTime = 2

				for t = 0, maxTime, stepSize do

					local x = startPos.X + finalVelocity.X * t

					local y = startPos.Y + finalVelocity.Y * t + 0.5 * gravity * t^2

					local z = startPos.Z + finalVelocity.Z * t

					table.insert(points, Vector3.new(x, y, z))

				end

				for i = 1, #points - 1 do

					local line = Instance.new("Part")

					line.Anchored = true

					line.CanCollide = false

					line.Material = Enum.Material.Neon

					line.Color = Color3.fromRGB(255, 255, 255)

					line.Size = Vector3.new(0.1, 0.1, (points[i+1] - points[i]).Magnitude)

					line.CFrame = CFrame.new(points[i], points[i+1]) * CFrame.new(0, 0, -line.Size.Z / 2)

					line.Parent = predics

					Debris:AddItem(line, 0.1)

				end

			end

		end

		while hum and hum.Parent do

			if hum.Health > 0 then

				drawPrediction()

			else

				predics:Destroy()

				break

			end

			if not grass:FindFirstChild("pizza_piece") then

				predics:Destroy()

				break

			end

			task.wait(0.1)

		end

	end)

	task.spawn(function()

		while grass:FindFirstChild("pizza_piece") do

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

	local ballTrail

	ballTrail = game:GetService("RunService").RenderStepped:Connect(function()

		local ball = workspace.Terrain:FindFirstChild("Ball")

		if ball then

			if not ball:FindFirstChild("EMTATRAIL") then

				if not grass:FindFirstChild("pizza_piece") then

					ballTrail:Disconnect()

				end

				local ballHitbox = Instance.new("Part")

				ballHitbox.Shape = "Ball"

				ballHitbox.Color = Color3.fromRGB(255, 255, 255)

				ballHitbox.Size = Vector3.new(10, 10, 10)

				ballHitbox.Transparency = 0.8

				ballHitbox.CanCollide = false

				ballHitbox.CanQuery = false

				ballHitbox.CanTouch = false

				ballHitbox.TopSurface = Enum.SurfaceType.Smooth

				ballHitbox.BottomSurface = Enum.SurfaceType.Smooth

				ballHitbox.CFrame = ball.CFrame

				local weldHitbox = Instance.new("WeldConstraint")

				weldHitbox.Part0 = ballHitbox

				weldHitbox.Part1 = ball

				weldHitbox.Parent = ballHitbox

				ballHitbox.Parent = ball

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

	task.wait(90-21)

	--end

	surfaceGui:Destroy()

	game.TweenService:Create(Lighting, TweenInfo.new(1), {Brightness = 3}):Play()

	game.TweenService:Create(Lighting, TweenInfo.new(1), {Ambient = Color3.fromRGB(255, 255, 255)}):Play()

	game.TweenService:Create(Lighting, TweenInfo.new(1), {ExposureCompensation = 0.2}):Play()

	game.TweenService:Create(Lighting, TweenInfo.new(1), {ClockTime = 12}):Play()

	game.TweenService:Create(Lighting, TweenInfo.new(1), {GeographicLatitude = 23}):Play()

	ballTrail:Disconnect()

	attachment1:Destroy()

	attachment2:Destroy()

	beam:Destroy()

	game.TweenService:Create(music, TweenInfo.new(1), {Volume = 0}):Play()

	task.delay(1, function()

		music:Destroy()

	end)

	local ball = workspace.Terrain:FindFirstChild("Ball")

	if ball:FindFirstChild("EMTATRAIL") then

		ball:FindFirstChild("EMTATRAIL"):Destroy()

	end

end

local function load(char)

	local holder = Instance.new("Frame")

	holder.Size = UDim2.new(0, 105, 0, 105)

	holder.Position = UDim2.new(0.95, 0, -1.24, 0)

	holder.BackgroundTransparency = 1

	holder.ClipsDescendants = true

	holder.Parent = PlayerGui:WaitForChild("Hotbar").MagicHealth

	local sheet = Instance.new("ImageButton")

	sheet.Image = "rbxassetid://108047490157187"

	sheet.Size = UDim2.new(0, 420, 0, 420)

	sheet.Position = UDim2.new(0, 0, 0, 0)

	sheet.BackgroundTransparency = 1

	sheet.Parent = holder

	local timer = game:GetService("ReplicatedStorage").workspace.timer

	sheet.MouseButton1Down:Connect(function()

		if timer.Value >= 0 and timer.Value <= startTime and plr.Team ~= game.Teams.lobby and plr.Character.state.stun.Value == false then

			start()

		end

	end)

	task.spawn(function()

		local rows, cols = 4, 4

		local totalFrames = rows * cols

		local frame = 0

		local fps = 12

		local frameTime = 1 / fps

		local frameSize = 105

		local timer = game:GetService("ReplicatedStorage").workspace.timer

		while true do

			if timer.Value >= 0 and timer.Value <= startTime then

				holder.Visible = true

			else

				holder.Visible = false

			end

			frame = (frame % totalFrames) + 1

			local col = (frame - 1) % cols

			local row = math.floor((frame - 1) / cols)

			sheet.Position = UDim2.new(0, -col * frameSize, 0, -row * frameSize)

			task.wait(frameTime)

		end

	end)

end

load(plr.Character)

plr.CharacterAdded:Connect(function(char)

	repeat

		task.wait()

	until plr.Team ~= game.Teams.lobby

	task.wait(0.1)

	load(char)

end)

--start()

game.UserInputService.InputBegan:Connect(function(input, bg)

	if input.KeyCode == Enum.KeyCode.M and not bg then

		local timer = game:GetService("ReplicatedStorage").workspace.timer

		if timer.Value >= 0 and timer.Value <= startTime and plr.Team ~= game.Teams.lobby and plr.Character.state.stun.Value == false then

			start()

		end

	end

end)
