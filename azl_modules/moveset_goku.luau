local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local plr = Players.LocalPlayer

--- buffers brrrrrr
local buffers = setmetatable({}, {__index = function(_, k) return k end})

NET = (function()
    local Packets = require(game:GetService("ReplicatedStorage"):WaitForChild("packets"))

    local function convertToString(inputData)
        if type(inputData) == "string" then return inputData end
        if typeof(inputData) == "buffer" then return buffer.tostring(inputData) end
    end

    local netShim = {}

    function netShim.FireServer(_, dataBuffer, actionsList)
        local bufferType = convertToString(dataBuffer)

        if bufferType == "base" then
            if type(actionsList) ~= "table" then return end

            for _, primaryAction in ipairs(actionsList) do
                if type(primaryAction) == "table" then
                    pcall(function()
                        Packets.use.send(primaryAction)
                    end)
                end
            end

        elseif bufferType == "grabball" then
            pcall(function()
                if Packets.findBall then
                    Packets.findBall.send()
                else
                    Packets.use.send({"tackle"})
                end
            end)
        end
    end

    netShim.fireServer = netShim.FireServer
    return netShim
end)()
---

local spiritbombfx = "https://raw.githubusercontent.com/41TZ-AltZ/woo-woo/main/azl_modules/spirit_bomb_fx.luau"
print("hello goku (v1.3)")

local disabled = false

local names = {
    "Strong Shot",
    "Dragon Combo",
    "Instant Transmission",
    "Ultra Instinct",
    "Spirit Bomb"
}

task.spawn(function()
    while not disabled do
        local hotbar = plr:FindFirstChild("PlayerGui") and plr.PlayerGui:FindFirstChild("Hotbar")
        if hotbar and hotbar:FindFirstChild("Backpack") and hotbar.Backpack:FindFirstChild("Hotbar") then
            for i, name in ipairs(names) do
                local skill = hotbar.Backpack.Hotbar:FindFirstChild("skill" .. i)
                if skill and skill:FindFirstChild("Base") and skill.Base:FindFirstChild("ToolName") then
                    if skill.Base.ToolName.Text ~= name then
                        skill.Base.ToolName.Text = name
                    end
                end
            end
        end
        task.wait(0.25)
    end
end)

local theme = ReplicatedStorage.Resources.kaiser:FindFirstChild("kaiser theme")
if theme and theme:IsA("Sound") then theme.SoundId = "rbxassetid://113715007665627" end

local theme2 = ReplicatedStorage.Resources.isagi.theme
if theme2 and theme2:IsA("Sound") then theme2.SoundId = "rbxassetid://113715007665627" end

local function ult()
    local char = plr.Character
    local flow = char:FindFirstChild("state") and char.state:FindFirstChild("flow")
    if not flow or flow.Value ~= 100 or not char:GetAttribute("FlowActive") then return end
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if disabled then return end

    if input.KeyCode == Enum.KeyCode.F4 then
        disabled = true
        return
    end

    if input.KeyCode == Enum.KeyCode.One then
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        if not char or not root or not hum then return end
        local stun = char:FindFirstChild("state") and char.state:FindFirstChild("stun")
        if stun and stun.Value == false then
            stun.Value = true
            task.wait(0.03)
            stun.Value = false
        end
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://99029473795892"
        local track = hum:LoadAnimation(anim)
        track:Play()
        task.wait(0.6)
        local forward = (root.CFrame - root.Position).LookVector
        NET:FireServer("base", {{"kick", 100, false, vector.create(forward.X, forward.Y + 0.3, forward.Z)}})
		local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://140668097319606"
        sound.Volume = 10
        sound.Parent = root
        sound:Play()
        game.Debris:AddItem(sound, 2)
    end

    if input.KeyCode == Enum.KeyCode.Two then
        local char = plr.Character
        local hum = char and char:FindFirstChild("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hum or not root then return end
        local stun = char:FindFirstChild("state") and char.state:FindFirstChild("stun")
        if stun and stun.Value == false then
            stun.Value = true
            task.wait(0.03)
            stun.Value = false
        end
        local leapAnim = Instance.new("Animation")
        leapAnim.AnimationId = "rbxassetid://120351399679118"
        local leapTrack = hum:LoadAnimation(leapAnim)
        leapTrack:Play()
        local forward = (root.CFrame - root.Position).LookVector
        root.Velocity = forward * 165 + Vector3.new(0, 95, 0)
        task.wait(0.45)
        leapTrack:Stop()
        task.wait(0.1)
        local uppercutAnim = Instance.new("Animation")
        uppercutAnim.AnimationId = "rbxassetid://124313162244889"
        local uppercutTrack = hum:LoadAnimation(uppercutAnim)
        uppercutTrack:Play()
        task.wait(0.25)
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://140668097319606"
        sound.Volume = 10
        sound.Parent = root
        sound:Play()
        game.Debris:AddItem(sound, 2)
        NET:FireServer("base", {{"kick", 100, false, vector.create(forward.X, forward.Y -10, forward.Z)}})
    end

    if input.KeyCode == Enum.KeyCode.Three then
        local char = plr.Character
        local hum = char and char:FindFirstChild("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hum or not root then return end
        local stun = char:FindFirstChild("state") and char.state:FindFirstChild("stun")
        if stun and stun.Value == false then
            stun.Value = true
            task.wait(0.03)
            stun.Value = false
        end
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://136837676477730"
        local track = hum:LoadAnimation(anim)
        track:Play()
        task.delay(0.5, function()
            track:Stop()
        end)
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://4861638982"
        sound.Volume = 1
        sound.Parent = root
        sound:Play()
        game.Debris:AddItem(sound, 2)
        local forward = (root.CFrame - root.Position).LookVector
        local distance = 65
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {char}
        rayParams.FilterType = Enum.RaycastFilterType.Blacklist
        local result = workspace:Raycast(root.Position, forward * distance, rayParams)
        if result then
            local hitPos = result.Position
            local safeOffset = forward * 2
            root.CFrame = CFrame.new(hitPos - safeOffset, hitPos - safeOffset + root.CFrame.LookVector)
        else
            root.CFrame = root.CFrame + forward * distance
        end
        local flash = Instance.new("ColorCorrectionEffect")
        flash.Name = "transmissionflash"
        flash.Enabled = true
        flash.Saturation = -1
        flash.Contrast = 0
        flash.Brightness = 0
        flash.Parent = Lighting
        local flashIn = TweenService:Create(flash, TweenInfo.new(0.1), {
            Contrast = 3,
            Brightness = 0.5
        })
        local flashOut = TweenService:Create(flash, TweenInfo.new(0.2), {
            Contrast = 0,
            Brightness = 0,
            Saturation = 0
        })
        flashIn:Play()
        flashIn.Completed:Connect(function()
            flashOut:Play()
            flashOut.Completed:Connect(function()
                flash:Destroy()
            end)
        end)
    end

    if input.KeyCode == Enum.KeyCode.Four then
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not root then return end
        local stun = char:FindFirstChild("state") and char.state:FindFirstChild("stun")
        if stun and not stun.Value then
            stun.Value = true
            task.wait(0.03)
            stun.Value = false
        end
        local SoundService = game:GetService("SoundService")
        local intro = Instance.new("Sound")
        intro.SoundId = "rbxassetid://106068332784548"
        intro.Volume = 1
        intro.Looped = false
        intro.Parent = SoundService
        local looped = Instance.new("Sound")
        looped.SoundId = "rbxassetid://8627570021"
        looped.Volume = 1
        looped.Looped = true
        looped.Parent = SoundService
        local emitterTemplate = ReplicatedStorage.Resources.mvpAssets.dawnwalkerMVP.Aura.Enable2.Attatchment:GetChildren()[3]
		emitterTemplate.Color = ColorSequence.new({
    		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 0)),
    		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 0))
		})
		emitterTemplate.LightEmission = 3
		emitterTemplate.Rate = emitterTemplate.Rate * 1.5
        local clones = {}
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://126933926912872"
        local track = char:FindFirstChildOfClass("Humanoid"):LoadAnimation(anim)
        track:Play(0, 1, 1.55)
        intro:Play()
        task.delay(1.2, function()
            intro:Stop()
            looped:Play()
        end)
        task.delay(1.2, function()
    	for i = 1, 3 do
        	local attachment = Instance.new("Attachment")
        	attachment.Name = "particleoffset"
        	attachment.Parent = root
        	attachment.Position = Vector3.new(0, -3.5, 0)

        	local clone = emitterTemplate:Clone()
        	clone.Parent = attachment
        	clone.Enabled = true
        	table.insert(clones, clone)
    		end
		end)
        task.delay(1.3, function()
            track:Stop()
        end)
        local active = true
        task.delay(15, function() active = false end)
        task.delay(13, function()
            TweenService:Create(intro, TweenInfo.new(2), {Volume = 0}):Play()
            TweenService:Create(looped, TweenInfo.new(2), {Volume = 0}):Play()
            for _, clone in ipairs(clones) do
                if clone and clone:IsA("ParticleEmitter") then
                    TweenService:Create(clone, TweenInfo.new(2), {Rate = 0}):Play()
                    clone.Lifetime = NumberRange.new(0.5)
                end
            end
            task.delay(2.5, function()
                for _, clone in ipairs(clones) do
                    if clone then
                        clone:Destroy()
                    end
                end
                intro:Stop()
                looped:Stop()
            end)
        end)
        local animId = "rbxassetid://109744655458082"
        RunService.Stepped:Connect(function()
            if not active then return end
            local root = char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            for _, target in ipairs(Players:GetPlayers()) do
                if target ~= plr and target.Character and target.Team ~= plr.Team then
                    local hrp = target.Character:FindFirstChild("HumanoidRootPart")
                    local anims = target.Character:FindFirstChildOfClass("Humanoid") and target.Character:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator")
                    if hrp and anims and (root.Position - hrp.Position).Magnitude <= 35 then
                        for _, track in ipairs(anims:GetPlayingAnimationTracks()) do
                            if track.Animation.AnimationId == animId then
                                NET:FireServer("base", {{"dribble", false}})
                                break
                            end
                        end
                    end
                end
            end
        end)
    end

    if input.KeyCode == Enum.KeyCode.Five then
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not root then return end
        if not char:GetAttribute("FlowActive") then return end
        local stun = char:FindFirstChild("state") and char.state:FindFirstChild("stun")
        if stun and stun.Value == false then
            stun.Value = true
            task.wait(0.03)
            stun.Value = false
        end
        loadstring(game:HttpGet(spiritbombfx))()
        task.delay(5.5, function()
            local original = root.CFrame
            local goal = plr.Team.Name == "A" and workspace.map:FindFirstChild("Bgoal") or workspace.map:FindFirstChild("Agoal")
            if goal and goal:IsA("BasePart") then
                root.Anchored = false
                root.CFrame = goal.CFrame
                task.wait(0.2)
                NET:FireServer("base", {{"kick", 30, true, vector.create(0, 1, 0)}})
                task.delay(0.2, function()
                    root.CFrame = original
                end)
            end
        end)
    end

    if input.KeyCode == Enum.KeyCode.G then
        ult()
    end
end)
