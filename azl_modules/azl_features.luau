local C = ...
local Players = C.Players
local ReplicatedStorage = C.ReplicatedStorage
local RunService = C.RunService
local UserInputService = C.UserInputService
local TweenService = C.TweenService
local Debris = C.Debris
local Lighting = C.Lighting
local SoundService = C.SoundService
local Workspace = C.Workspace
local StarterGui_real = C.StarterGui_real
local HttpService = C.HttpService
local TeamsService = C.TeamsService
local player = C.player
local lobbyTeam = C.lobbyTeam
C.trackConn(C.TeamsService.ChildAdded:Connect(function(t) if t.Name == "lobby" then lobbyTeam = t end end))
local genv = C.genv
local compile = C.compile
local fetch = C.fetch
local isAlive = C.isAlive
local trackConn = C.trackConn
local Window = C.Window
local win = C.win
local Tabs = C.Tabs
local exploittab = C.exploittab
local misctab = C.misctab
local teleporttab = C.teleporttab
local helptab = C.helptab
local Lang = C.Lang
local Config = C.Config
local Shared = C.Shared
local notify = C.notify
local ByteNetReliable = C.ByteNetReliable
local BufBase = C.BufBase
local BufGrab = C.BufGrab
local getPackets = C.getPackets
local selectRole = C.selectRole
local fireBase = C.fireBase
local refreshChar = C.refreshChar
local getBall = C.getBall
local getRoot = C.getRoot
local getHumanoid = C.getHumanoid
local hasball = C.hasball
local ingame = C.ingame
local parseKey = C.parseKey
local loadAzlModule = C.loadAzlModule
local loadAzlModuleIsolated = C.loadAzlModuleIsolated
local INLINE_MODULES = C.INLINE_MODULES

do
    helptab:Label("Nexara · Azure Latch")
    helptab:Label("Show / Hide GUI: Right Ctrl (Changeable In Settings Tab)")
    helptab:Dropdown("Language", { "English", "ไทย" }, function(v)
        Lang.set(v == "ไทย" and "th" or "en")
        Config.set("lang", Lang.cur)
        notify(Lang.L("Language", "ภาษา"), v, 2)
    end)
    helptab:Button("Copy Discord Server Invite", "Copies The Discord Invite To Your Clipboard.", function()
        notify("Discord Invite", "Copied to your clipboard!", 3, "OK")
        if setclipboard then pcall(setclipboard, "https://discord.gg/nexara") end
    end)
    helptab:Section("Credits")
    helptab:Label("Studio: Nexara")
    helptab:Label("Credits: Alternate")
    helptab:Label("Discord: discord.gg/nexara")
    teleporttab:Label("Map Teleports, No Prerequisites To Use!")
    misctab:Label("Miscellaneous Features, They Give No Advantages In-Game!")
    exploittab:Label("Farming tools and server safety.")
end

do
    local meta = Tabs.visuals:Folder("Metavision (Blatant)", "Blatant/Metavision Features.")
    local function runInline(key)
        local fn = INLINE_MODULES[key]
        if not fn then return end
        local ok, err = pcall(fn)
        if not ok then warn("[Nexara] " .. key .. ": " .. tostring(err)) end
    end
    meta:Button("Metavision V1", "Emulates Isagi's Metavision.", function()
        task.spawn(runInline, "metavision_v1")
    end)
    meta:Button("Metavision V2", "Below 1:30 only. Click puzzle piece to activate.", function()
        task.spawn(runInline, "metavision_v2")
    end)
end
do
    local ballfolder = Tabs.ball:Folder("Ball Control", "Blatant/Ball Features.")
    local agState = { enabled = false, conn = nil }
    ballfolder:Toggle("Auto Goal", "Attempts To Steal The Ball And Score.", function(v)
        agState.enabled = v
        notify("Auto Goal", v and "Enabled." or "Disabled.", 1)
        if agState.conn then agState.conn:Disconnect(); agState.conn = nil end
        if not v then return end
        local map   = Workspace:FindFirstChild("map")
        local agoal = map and map:FindFirstChild("Agoal")
        local bgoal = map and map:FindFirstChild("Bgoal")
        if not (agoal and bgoal) then
            notify("Auto Goal", "ไม่พบสนาม (อยู่ใน Lobby?)", 2)
            return
        end
        local busy = false
        local function disableCollisions()
            local gk = map:FindFirstChild("gkbarriar")
            if gk then
                if gk:FindFirstChild("A") then gk.A.CanCollide = false end
                if gk:FindFirstChild("B") then gk.B.CanCollide = false end
            end
            agoal.CanCollide = false
            bgoal.CanCollide = false
        end
        local function stealBall()
            local root = getRoot()
            local ball = getBall()
            if root and ball then
                root.CFrame = CFrame.new(ball.Position.X, 0, ball.Position.Z)
            end
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= player and plr.Character then
                    local ob = plr.Character:FindFirstChild("Ball")
                    local or_ = plr.Character:FindFirstChild("HumanoidRootPart")
                    if ob and or_ and root then
                        root.CFrame = ob.CFrame
                        fireBase({{"tackle"}})
                    end
                end
            end
        end
        agState.conn = RunService.Heartbeat:Connect(function()
            if not agState.enabled or busy then return end
            busy = true
            pcall(function()
                if not ingame() then return end
                disableCollisions()
                stealBall()
                local root = getRoot()
                if hasball() and root and player.Team then
                    root.CFrame = (player.Team.Name == "A" and bgoal or agoal).CFrame
                    task.wait(0.185)
                    fireBase({{"kick", 20, false, vector.create(0, 1, 0)}})
                end
            end)
            busy = false
        end)
    end)
    local abState = { enabled = false }
    ballfolder:Toggle("Always Ball", "Always hold the ball (zero-g while active).", function(v)
        abState.enabled = v
        notify("Always Ball", v and "Enabled." or "Disabled.", 1)
        if v then
            abState.gravity = abState.gravity or Workspace.Gravity
            Workspace.Gravity = 0
            task.spawn(function()
                while abState.enabled do
                    local root = getRoot()
                    local ball = getBall()
                    if root and ball then root.CFrame = CFrame.new(ball.Position) end
                    for _, plr in pairs(Players:GetPlayers()) do
                        if plr ~= player and plr.Character then
                            local ob = plr.Character:FindFirstChild("Ball")
                            if ob and root then
                                root.CFrame = ob.CFrame
                                fireBase({{"tackle"}})
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        else
            Workspace.Gravity = abState.gravity or 196.2
            abState.gravity = nil
        end
    end)
    local flowActive = false
    local flowThread = nil
    local flowOriginalCFrame = nil
    local flowPart = Instance.new("Part")
    flowPart.Size = Vector3.new(150, 1, 150)
    flowPart.Anchored = true; flowPart.CanCollide = true
    flowPart.Position = Vector3.new(-782, 2500, 1262)
    flowPart.Parent = Workspace
    Shared.toggleOffs[#Shared.toggleOffs + 1] = function() flowPart:Destroy() end
    ballfolder:Button("Get Flow (Req. Ball)", "Click to attempt / cancel.", function()
        local char = player.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if flowActive then
            flowActive = false
            if flowThread then task.cancel(flowThread); flowThread = nil end
            if flowOriginalCFrame then root.CFrame = flowOriginalCFrame end
            return
        end
        flowActive = true
        flowOriginalCFrame = root.CFrame
        root.CFrame = flowPart.CFrame + Vector3.new(0, 5, 0)
        task.wait(0.67)
        flowThread = task.spawn(function()
            local pf  = Workspace:WaitForChild("characters"):WaitForChild(player.Name)
            local flow= pf:WaitForChild("state"):WaitForChild("flow")
            local gks = { A = Workspace.gks:FindFirstChild("A"), B = Workspace.gks:FindFirstChild("B") }
            local preferredGK
            local tn = player.Team and player.Team.Name:lower() or ""
            if tn:find("a") or tn == "red" then preferredGK = gks.A or gks.B
            elseif tn:find("b") or tn == "blue" then preferredGK = gks.B or gks.A end
            if not preferredGK then
                notify("oops!!! error!!", "no AI gk found. cannot get flow.", 5)
                if flowOriginalCFrame and root and root.Parent then root.CFrame = flowOriginalCFrame end
                flowActive = false; return
            end
            local function kickOnce()
                fireBase({{"kick", 1, false, vector.create(0,1,0)}})
            end
            local function findBallLocal()
                return getBall() or char:FindFirstChild("Ball", true) or pf:FindFirstChild("Ball", true)
            end
            local function iHaveBall(ball)
                return ball.Parent and (ball:IsDescendantOf(char) or ball:IsDescendantOf(pf))
            end
            local function waitForBall(ball, timeout, stopAtFull)
                local start = os.clock()
                while flowActive and os.clock() - start < timeout do
                    if stopAtFull and flow.Value >= 100 then return false end
                    if not ball or not ball.Parent then ball = findBallLocal()
                    elseif iHaveBall(ball) then return true
                    elseif ball.Parent == Workspace.Terrain then
                        root.CFrame = ball.CFrame + Vector3.new(0,5,0)
                    end
                    task.wait(0.05)
                end
                return false
            end
            while flowActive and flow.Value < 100 do
                for i = 1, 25 do
                    if not flowActive or flow.Value >= 100 then break end
                    kickOnce(); task.wait(0.15)
                end
                if not flowActive or flow.Value >= 100 then break end
                task.wait(0.5)
                local ball = findBallLocal()
                local tCF  = preferredGK.PrimaryPart and preferredGK.PrimaryPart.CFrame or preferredGK:GetPivot()
                root.CFrame = tCF + Vector3.new(0,5,0)
                task.wait(0.25)
                for i = 1,2 do if not flowActive or flow.Value >= 100 then break end; kickOnce(); task.wait(0.12) end
                if not flowActive or flow.Value >= 100 then break end
                task.wait(1)
                waitForBall(ball, 30, true)
                if not flowActive or flow.Value >= 100 then break end
                task.wait(0.2)
                root.CFrame = flowPart.CFrame + Vector3.new(0,5,0)
                task.wait(0.5)
            end
            task.wait(0.5)
            if flowActive and flow.Value >= 100 then waitForBall(findBallLocal(), 15, false) end
            task.wait(0.75)
            if flowActive and root and root.Parent and flowOriginalCFrame then root.CFrame = flowOriginalCFrame end
            flowActive = false; flowThread = nil
        end)
    end)
    local function makeStealState() return { active = false } end
    local function stealButton(label, desc, skill, interval, bringBack)
        local st = makeStealState()
        ballfolder:Button(label, desc, function()
            local char = player.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            if st.active then st.active = false; return end
            st.active = true
            task.spawn(function()
                local orig = hrp.CFrame
                while st.active and hrp and hrp.Parent and player.Character
                    and not player.Character:FindFirstChild("Ball") do
                    local ball = getBall()
                    if ball then hrp.CFrame = CFrame.new(ball.Position) end
                    for _, p in Players:GetPlayers() do
                        if not st.active then break end
                        if p ~= player then
                            local b = p.Character and p.Character:FindFirstChild("Ball")
                            if b then
                                hrp.CFrame = b.CFrame
                                fireBase({{skill}})
                            end
                        end
                    end
                    task.wait(interval)
                end
                if bringBack and st.active and hrp and hrp.Parent
                    and player.Character and player.Character:FindFirstChild("Ball") then
                    hrp.CFrame = orig
                end
                st.active = false
            end)
        end)
    end
    stealButton("Steal Ball",        "Repeatedly attempts to get the ball. Click again to cancel.", "tackle",  0.05, false)
    stealButton("Bring Ball",        "Steals then teleports back. Click again to cancel.",          "tackle",  0.05, true)
    stealButton("Steal Ball (Aiku)", "Reflex tackle steal. Click again to cancel.",                 "skill2",  0.05, false)
    stealButton("Bring Ball (Aiku)", "Reflex tackle then teleport back. Click again to cancel.",    "skill2",  0.7,  true)
    local stealActive = false
    local function runBallSteal(skillName, returnToOrigin)
        local hrp = getRoot()
        if not hrp then return end
        if stealActive then
            stealActive = false
            notify("Ball Control", "Stopped.", 1)
            return
        end
        stealActive = true
        task.spawn(function()
            local orig = hrp.CFrame
            while stealActive and isAlive() and hrp and hrp.Parent and not hasball() do
                local ball = getBall()
                if ball then hrp.CFrame = CFrame.new(ball.Position) end
                for _, p in Players:GetPlayers() do
                    if not stealActive or not isAlive() then break end
                    if p ~= player then
                        local ob = p.Character and p.Character:FindFirstChild("Ball")
                        if ob then
                            hrp.CFrame = ob.CFrame
                            fireBase({ { skillName } })
                        end
                    end
                end
                task.wait()
            end
            if returnToOrigin and hrp and hrp.Parent and hasball() then
                hrp.CFrame = orig
            end
            stealActive = false
        end)
    end
    ballfolder:Button("Steal Ball", "Repeatedly Attempts To Get The Ball. Click Again To Cancel.", function()
        runBallSteal("tackle", false)
    end)
    ballfolder:Button("Bring Ball", "Steals The Ball Then Teleports Back. Click Again To Cancel.", function()
        runBallSteal("tackle", true)
    end)
    ballfolder:Button("Steal Ball (Aiku)", "Repeatedly Attempts To Get The Ball Via Reflex Tackle. Click Again To Cancel.", function()
        runBallSteal("skill2", false)
    end)
    ballfolder:Button("Bring Ball (Aiku)", "Steals The Ball Via Reflex Tackle Then Teleports Back. Click Again To Cancel.", function()
        runBallSteal("skill2", true)
    end)
end
do
    local nocd = Tabs.ball:Folder("No Cooldown", "Blatant/No Cooldown Features.")
    nocd:Label("No Cooldown Features. PC only.")
    local forward_anim  = "rbxassetid://79394729551302"
    local sideright_anim= "rbxassetid://114016332539655"
    local sideleft_anim = "rbxassetid://100207093237932"
    local dashState = {
        ForwardRushEnabled = false,
        SideDashEnabled    = false,
        lastForwardRush    = 0,
        lastSideDash       = 0,
        character = nil, humanoid = nil, rootPart = nil,
        dashBindsSetup     = false,
    }
    local function updateCharacter()
        dashState.character = player.Character or player.CharacterAdded:Wait()
        dashState.humanoid  = dashState.character:WaitForChild("Humanoid")
        dashState.rootPart  = dashState.character:WaitForChild("HumanoidRootPart")
    end
    task.spawn(updateCharacter)
    trackConn(player.CharacterAdded:Connect(updateCharacter))
    local function isAnimPlaying(animId)
        if not dashState.humanoid then return false end
        for _, t in ipairs(dashState.humanoid:GetPlayingAnimationTracks()) do
            if t.Animation and t.Animation.AnimationId == animId then return true end
        end
        return false
    end
    local function isAnySideDash()
        return isAnimPlaying(sideright_anim) or isAnimPlaying(sideleft_anim)
    end
    local function clearDashForces()
        if not dashState.rootPart then return end
        for _, c in ipairs(dashState.rootPart:GetChildren()) do
            if c:IsA("BodyVelocity") and c.Name:match("^DashBV_") then c:Destroy() end
        end
    end
    local function playOneshotSound(id)
        local s = Instance.new("Sound"); s.SoundId = id
        s.Parent = dashState.rootPart; s:Play()
        s.Ended:Connect(function() s:Destroy() end)
    end
    local function playAnim(id)
        local animator = dashState.humanoid:FindFirstChildOfClass("Animator")
            or Instance.new("Animator", dashState.humanoid)
        local a = Instance.new("Animation"); a.AnimationId = id
        animator:LoadAnimation(a):Play()
    end
    local function forwardRush()
        if not dashState.ForwardRushEnabled or not dashState.humanoid or not dashState.rootPart then return end
        if tick() - dashState.lastForwardRush < 0.75 then return end
        if isAnimPlaying(forward_anim) then return end
        dashState.lastForwardRush = tick()
        clearDashForces()
        playAnim(forward_anim)
        playOneshotSound("rbxassetid://105267293181745")
        local bv = Instance.new("BodyVelocity")
        bv.Name = "DashBV_" .. os.clock()
        bv.MaxForce = Vector3.new(2e6, 2e4, 2e6)
        bv.P = 1500; bv.Parent = dashState.rootPart
        local dashId = "FR_" .. os.clock()
        RunService:BindToRenderStep(dashId, Enum.RenderPriority.Character.Value + 10, function()
            if not dashState.rootPart or not dashState.rootPart.Parent or not bv.Parent then
                RunService:UnbindFromRenderStep(dashId); bv:Destroy(); return
            end
            bv.Velocity = dashState.rootPart.CFrame.LookVector * 100
        end)
        task.delay(0.5, function() RunService:UnbindFromRenderStep(dashId); pcall(bv.Destroy, bv) end)
    end
    local function sideDash(dir)
        if not dashState.SideDashEnabled or not dashState.humanoid or not dashState.rootPart then return end
        if tick() - dashState.lastSideDash < 0.3 then return end
        if isAnySideDash() then return end
        dashState.lastSideDash = tick()
        clearDashForces()
        playAnim(dir == "right" and sideright_anim or sideleft_anim)
        playOneshotSound("rbxassetid://71212694698006")
        local bv = Instance.new("BodyVelocity")
        bv.Name = "DashBV_" .. os.clock()
        bv.MaxForce = Vector3.new(2e6, 2e4, 2e6)
        bv.P = 1500; bv.Parent = dashState.rootPart
        local dashId = "SD_" .. os.clock()
        local speed = dir == "right" and 75 or -75
        RunService:BindToRenderStep(dashId, Enum.RenderPriority.Character.Value + 10, function()
            if not dashState.rootPart or not dashState.rootPart.Parent or not bv.Parent then
                RunService:UnbindFromRenderStep(dashId); bv:Destroy(); return
            end
            bv.Velocity = dashState.rootPart.CFrame.RightVector * speed
        end)
        task.delay(0.4, function() RunService:UnbindFromRenderStep(dashId); pcall(bv.Destroy, bv) end)
    end
    nocd:Toggle("No Rush Cooldown", "Emulates no rush cooldown.", function(v)
        dashState.ForwardRushEnabled = v
        notify("No Rush CD", dashState.ForwardRushEnabled and "Enabled." or "Disabled.")
    end)
    nocd:Toggle("No Side Dash Cooldown", "Emulates no side dash cooldown.", function(v)
        dashState.SideDashEnabled = v
        notify("No Side Dash CD", dashState.SideDashEnabled and "Enabled." or "Disabled.")
    end)
    if not dashState.dashBindsSetup then
        dashState.dashBindsSetup = true
        trackConn(UserInputService.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == Enum.KeyCode.F then forwardRush()
            elseif input.KeyCode == Enum.KeyCode.Q then
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then sideDash("right")
                elseif UserInputService:IsKeyDown(Enum.KeyCode.A) then sideDash("left") end
            end
        end))
    end
end
do
    local breakball = Tabs.ball:Folder("Break Ball", "Blatant/Break Ball Features.")
    breakball:Button("Break Ball (Player Method, Req. Ball)", "Breaks the ball by going extremely high up.", function()
        local basePos  = Vector3.new(-190, 14864566, 492)
        local partSize = Vector3.new(10, 1, 10)
        for x = 0,2 do for z = 0,2 do
            local p = Instance.new("Part")
            p.Size = partSize; p.Anchored = true; p.CanCollide = true
            p.Position = basePos + Vector3.new(x*(partSize.X), 0, z*(partSize.Z))
            p.Parent = Workspace
        end end
        local char = player.Character or player.CharacterAdded:Wait()
        char:WaitForChild("HumanoidRootPart").CFrame = CFrame.new(basePos + Vector3.new(0,1e14,0))
    end)
    breakball:Button("Break Ball (Ball Method, Req. Ball)", "Breaks the ball by kicking it out of bounds.", function()
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp  = char:FindFirstChild("HumanoidRootPart")
        local vim  = game:GetService("VirtualInputManager")
        if hrp then
            local orig = hrp.Position
            hrp.CFrame = CFrame.new(-390, 475, 354)
            task.wait(0.3)
            vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            task.wait(0.1)
            vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
            task.wait(0.3)
            hrp.CFrame = CFrame.new(orig)
        end
    end)
    breakball:Button("Permanent Break Ball (Req. Ball)", "Places ball in the void.", function()
        Workspace.FallenPartsDestroyHeight = -50000
        player.Character:SetPrimaryPartCFrame(CFrame.new(1, -49999, 1))
    end)
end
do
    local notifsup = Tabs.visuals:Folder("Notification Suppression", "Silent/Notification Suppression.")
    notifsup:Label("Notification Suppression: Useful When Streaming.")
    notifsup:Toggle("Suppress Notifications", "Suppresses notifications on some features.", function(v)
        Shared.suppressNotifs = v
        notify("Notifications", v and "Suppressed." or "Removed Suppression.", 1)
    end)
end
do
    local ballmag = Tabs.assist:Folder("Ball Magnet", "Silent/Ball Magnet Features.")
    ballmag:Label("Ball Magnet — grabs ball from further away. Paused while holding right click (unless On Bind Held is on).")
    local bms = {
        active = false, conn = nil,
        lastFire = 0, fire_intrv = 0.01, radius = 7,
        hrp = nil,
        vizEnabled = false, hitbox = nil, vizLoop = nil,
        bindKey = nil, bindHeld = false,
    }
    local function bmsBindPressed(key)
        if not key then return false end
        if key.EnumType == Enum.UserInputType then return UserInputService:IsMouseButtonPressed(key) end
        return UserInputService:IsKeyDown(key)
    end
    ballmag:Toggle("Ball Magnet", "Ball Magnet, Uses Set Radius As Range.", function(v)
        bms.active = v
        notify("Ball Magnet", v and "Enabled." or "Disabled.", 1)
        if bms.conn then bms.conn:Disconnect(); bms.conn = nil end
        if not v then return end
        bms.conn = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
            local radius = bms.radius or 1
            if radius < 2 or hasball() then return end
            if bms.bindHeld then
                if not bmsBindPressed(bms.bindKey) then return end
            elseif UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                return
            end
            local ball = getBall()
            if not ball then return end
            local hrp = bms.hrp
            if not hrp or not hrp.Parent then return end
            if (hrp.Position - ball.Position).Magnitude <= radius
                and (time() - bms.lastFire) >= bms.fire_intrv then
                bms.lastFire = time()
                pcall(ByteNetReliable.FireServer, ByteNetReliable, BufGrab)
            end
        end))
    end)
    ballmag:Slider("Ball Magnet Radius", 7, 7, 25, 0.5, function(v) bms.radius = v end)
    ballmag:Textbox("Ball Magnet Bind", "Key for On Bind Held (Example: E, M1, Mouse2). Blank or None unbinds.", function(v)
        local key = parseKey(v, true)
        if key == nil then
            notify("Ball Magnet Bind", "Invalid key: '" .. tostring(v) .. "'. Bind was not changed.", 3)
            return
        end
        bms.bindKey = key or nil
        notify("Ball Magnet Bind", key and ("Bind set to: " .. key.Name .. ".") or "Bind is now unbound.", 2)
    end)
    ballmag:Toggle("Ball Magnet On Bind Held", "Ball Magnet only grabs while the bind key is held down.", function(v)
        bms.bindHeld = v
        notify("Ball Magnet On Bind Held", v and "Enabled." or "Disabled.", 1)
    end)
    local function setupBMSChar(char)
        bms.hrp = char:WaitForChild("HumanoidRootPart", 10)
    end
    if player.Character then task.spawn(setupBMSChar, player.Character) end
    trackConn(player.CharacterAdded:Connect(setupBMSChar))
    ballmag:Toggle("Ball Magnet Radius Hitbox", "Shows the magnet's radius hitbox.", function(v)
        bms.vizEnabled = v
        notify("Ball Magnet Radius Hitbox", v and "Enabled." or "Disabled.", 1)
        local function removeHitbox()
            if bms.hitbox then bms.hitbox:Destroy(); bms.hitbox = nil end
        end
        if bms.vizLoop then bms.vizLoop:Disconnect(); bms.vizLoop = nil end
        if not v then removeHitbox(); return end
        bms.vizLoop = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
            if not bms.vizEnabled or not bms.active then removeHitbox(); return end
            local ball = getBall()
            if not ball or not ball:IsA("MeshPart") then removeHitbox(); return end
            local radius = bms.radius or 1
            if radius < 2 then removeHitbox(); return end
            if not bms.hitbox then
                local hb = Instance.new("Part")
                hb.Name = "BallMagnetRange"
                hb.Shape = Enum.PartType.Ball
                hb.Material = Enum.Material.Neon
                hb.Color = Color3.fromRGB(15, 155, 155)
                hb.Transparency = 0.9; hb.CanCollide = false
                hb.CanTouch = false; hb.CanQuery = false
                hb.Anchored = true; hb.Massless = true
                hb.CastShadow = false
                hb.Parent = Workspace.CurrentCamera
                bms.hitbox = hb
            end
            local diameter = radius * 2
            if bms.hitbox.Size.X ~= diameter then bms.hitbox.Size = Vector3.new(diameter, diameter, diameter) end
            bms.hitbox.CFrame = ball.CFrame
        end))
    end)
end
do
    local autodrib = Tabs.assist:Folder("Auto Dribble / Counter", "Silent/Auto Dribble / Counter Features.")
    autodrib:Label("Set The Auto-Counter Number To Your Character's Counter Move.")
    local st = {
        autoSkills = {
            toggleDribble  = "dribble",
            toggleCounter1 = "skill1",
            toggleCounter2 = "skill2",
            toggleCounter3 = "skill3",
            toggleCounter4 = "skill4",
            toggleCounter5 = "skill5",
            toggleTSpecial = "Tspecialer",
        },
        toggleDribble  = false, toggleCounter1 = false,
        toggleCounter2 = false, toggleCounter3 = false,
        toggleCounter4 = false, toggleCounter5 = false,
        toggleTSpecial = false,
        keybindsEnabled = false, keybindSetup = false,
        cooldowns = {}, showActiveCounters = false,
        useClosestTeammate = false,
        mCD = 65, dribbleRadius = 30, showRings = false,
        fireRate = 0.05, playerCooldown = 0.33,
    }
    local rings = {}
    local RING_COLORS = { Counter = Color3.fromRGB(255, 70, 70), Dribble = Color3.fromRGB(70, 200, 255) }
    local function updRings()
        local hrp = st.showRings and getRoot()
        for key, radius in pairs({ Counter = st.mCD, Dribble = st.dribbleRadius }) do
            local r = rings[key]
            if hrp then
                if not r then
                    r = Instance.new("CylinderHandleAdornment")
                    r.Name, r.Color3, r.Transparency, r.Height = "Nexara" .. key .. "Ring", RING_COLORS[key], 0.3, 0.15
                    r.CFrame = CFrame.new(0, -2.9, 0) * CFrame.Angles(math.rad(90), 0, 0)
                    r.Parent = Workspace.CurrentCamera
                    rings[key] = r
                end
                r.Adornee, r.Radius, r.InnerRadius = hrp, radius, math.max(radius - 0.6, 0)
            elseif r then
                r:Destroy()
                rings[key] = nil
            end
        end
    end
    trackConn(player.CharacterAdded:Connect(function(c)
        c:WaitForChild("HumanoidRootPart", 10)
        updRings()
    end))
    local function notify2(title, text, dur)
        if not Shared.suppressNotifs then notify(title, text, dur) end
    end
    local pg = player:WaitForChild("PlayerGui")
    local oldCubes = pg:FindFirstChild("cubies")
    if oldCubes then oldCubes:Destroy() end
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "cubies"; screenGui.ResetOnSpawn = false; screenGui.Enabled = false
    screenGui.Parent = pg
    local counters = {
        {name="Auto Dribble",            key="toggleDribble",  bind="Z", cube="Z"},
        {name="Auto Counter (Move One)", key="toggleCounter1", bind="X", cube="1"},
        {name="Auto Counter (Move Two)", key="toggleCounter2", bind="C", cube="2"},
        {name="Auto Counter (Move Three)",key="toggleCounter3",bind="V", cube="3"},
        {name="Auto Counter (Move Four)", key="toggleCounter4",bind="N", cube="4"},
        {name="Auto Counter (Move Five)", key="toggleCounter5",bind="M", cube="5"},
        {name="T Special",               key="toggleTSpecial", bind="L", cube="L"},
    }
    local CUBE, GAP, LABEL_GAP, BELOW = 15, 3, 10, 30
    local cubes = {}
    local function fpsIcon()
        local hud = pg:FindFirstChild("ExtraHud")
        local fps = hud and hud:FindFirstChild("FPSCounter")
        return fps and fps:FindFirstChild("icon")
    end
    local function colorCubes()
        for i, c in ipairs(counters) do
            if cubes[i] then
                cubes[i].BackgroundColor3 = st[c.key] and Color3.fromRGB(0,255,100) or Color3.fromRGB(255,0,0)
            end
        end
    end
    local function positionCubes()
        local icon = fpsIcon()
        local x, y = 20, 200
        if icon then
            x, y = icon.AbsolutePosition.X, icon.AbsolutePosition.Y + icon.AbsoluteSize.Y + BELOW
        end
        screenGui:ClearAllChildren()
        cubes = {}
        for i, c in ipairs(counters) do
            local py = y + (i - 1) * (CUBE + GAP)
            local f = Instance.new("Frame")
            f.Name = "Cube_" .. c.cube; f.Size = UDim2.fromOffset(CUBE, CUBE)
            f.Position = UDim2.fromOffset(x, py); f.BorderSizePixel = 0; f.Parent = screenGui
            cubes[i] = f
            local l = Instance.new("TextLabel")
            l.Name = "Label_" .. c.cube; l.Size = UDim2.fromOffset(CUBE, CUBE)
            l.Position = UDim2.fromOffset(x + CUBE + LABEL_GAP, py); l.BackgroundTransparency = 1
            l.Text = c.cube; l.TextColor3 = Color3.new(1, 1, 1); l.TextSize = 14
            l.Font = Enum.Font.SourceSansBold; l.Parent = screenGui
        end
        colorCubes()
    end
    local function updcounterui()
        screenGui.Enabled = st.showActiveCounters
        if not st.showActiveCounters then return end
        if #cubes == 0 then positionCubes() else colorCubes() end
    end
    task.spawn(function()
        local hud = pg:WaitForChild("ExtraHud", 10)
        local fps = hud and hud:WaitForChild("FPSCounter", 10)
        local icon = fps and fps:WaitForChild("icon", 10)
        if icon then
            trackConn(icon:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
                if st.showActiveCounters then positionCubes() end
            end))
        end
    end)
    local function getcteammate()
        local root = getRoot()
        if not root then return nil end
        local closest, closestD = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= player and plr.Team == player.Team and plr.Character then
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local d = (root.Position - hrp.Position).Magnitude
                    if d < closestD then closestD = d; closest = plr end
                end
            end
        end
        return closest
    end
    local toggleKeys = {"toggleCounter1","toggleCounter2","toggleCounter3","toggleCounter4","toggleCounter5"}
    local function fireSkill(skillName, targetPlayer)
        if not hasball() then return end
        if st.useClosestTeammate and targetPlayer then
            ByteNetReliable:FireServer(BufBase, {{skillName, targetPlayer.Character}})
        else
            fireBase({{skillName}})
        end
    end
    local steal_set = {
        ["rbxassetid://109744655458082"] = true, ["rbxassetid://113088324958896"] = true,
        ["rbxassetid://96801747244950"] = true, ["rbxassetid://130345228612384"] = true,
        ["rbxassetid://82417661349987"] = true,
    }
    local connections = {}
    local function anyCounterOn()
        if st.toggleTSpecial or st.toggleDribble then return true end
        for i = 1, #toggleKeys do
            if st[toggleKeys[i]] then return true end
        end
        return false
    end
    local function montackleanim(animator, targetPlayer)
        if connections[targetPlayer] then
            if connections[targetPlayer].animLoop then connections[targetPlayer].animLoop:Disconnect() end
            if connections[targetPlayer].animatorConn then connections[targetPlayer].animatorConn:Disconnect() end
        end
        connections[targetPlayer] = {}
        connections[targetPlayer].animatorConn = animator.AnimationPlayed:Connect(function(animTrack)
            if not anyCounterOn() then return end
            if not steal_set[animTrack.Animation and animTrack.Animation.AnimationId] then return end
            if targetPlayer.Team == player.Team then return end
            local lastFire = 0
            local loopConn
            loopConn = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
                if not animTrack.IsPlaying or not hasball() then
                    if loopConn then loopConn:Disconnect() end; return
                end
                local now = tick()
                if st.cooldowns[targetPlayer] and now - st.cooldowns[targetPlayer] < st.playerCooldown then return end
                if now - lastFire < st.fireRate then return end
                lastFire = now
                local root = getRoot()
                local tHRP = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local dist = (root and tHRP) and (root.Position - tHRP.Position).Magnitude or 0
                local counter, dribble = dist <= st.mCD, st.toggleDribble and dist <= st.dribbleRadius
                if not (counter or dribble) then return end
                local tm = st.useClosestTeammate and getcteammate() or nil
                if counter then
                    for _, key in ipairs(toggleKeys) do
                        if st[key] then fireSkill(st.autoSkills[key], tm) end
                    end
                    if st.toggleTSpecial then fireSkill(st.autoSkills.toggleTSpecial, tm) end
                end
                if dribble then fireSkill(st.autoSkills.toggleDribble, tm) end
                st.cooldowns[targetPlayer] = now
            end))
            connections[targetPlayer].animLoop = loopConn
        end)
    end
    local function setupPlayer(plr)
        if plr == player then return end
        local function onCharAdded(char)
            local hum = char:WaitForChild("Humanoid", 6)
            if not hum then return end
            local animator = hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 4)
            if animator then montackleanim(animator, plr) end
        end
        if plr.Character then task.spawn(onCharAdded, plr.Character) end
        trackConn(plr.CharacterAdded:Connect(onCharAdded))
    end
    for _, plr in ipairs(Players:GetPlayers()) do setupPlayer(plr) end
    trackConn(Players.PlayerAdded:Connect(setupPlayer))
    trackConn(Players.PlayerRemoving:Connect(function(plr)
        if connections[plr] then
            for _, c in pairs(connections[plr]) do
                if typeof(c) == "RBXScriptConnection" then c:Disconnect() end
            end
            connections[plr] = nil
        end
        st.cooldowns[plr] = nil
    end))
    Shared.toggleOffs[#Shared.toggleOffs + 1] = function()
        for _, watchers in connections do
            for _, watcher in watchers do watcher:Disconnect() end
        end
        table.clear(connections)
    end
    local function createAutoCounter(label, toggleKey)
        autodrib:Toggle(label, function(v)
            if st.keybindsEnabled then
                notify2("calm error", "hey! dont use gui toggles with keybinds on!!! 😡", 3); return
            end
            st[toggleKey] = v
            notify2(label, st[toggleKey] and "Enabled." or "Disabled.", 3)
            updcounterui()
        end)
    end
    autodrib:Toggle("Show Active Auto Counters", "Shows your currently toggled auto counters.", function(v)
        st.showActiveCounters = v
        notify2("Status GUI", st.showActiveCounters and "Enabled." or "Disabled.", 3)
        updcounterui()
    end)
    autodrib:Toggle("Toggle Keybinds", "Toggle counters via keybinds.", function(v)
        st.keybindsEnabled = v
        notify2("Keybinds", st.keybindsEnabled and "Enabled." or "Disabled.", 3)
        updcounterui()
    end)
    autodrib:Toggle("Use Closest Teammate", "Skills target your closest teammate (pass-based counters).", function(v)
        st.useClosestTeammate = v
        notify2("Closest Teammate", st.useClosestTeammate and "Enabled." or "Disabled.", 3)
    end)
    autodrib:Slider("Counter Radius", 65, 25, 75, 1, function(v) st.mCD = v; updRings() end)
    autodrib:Slider("Dribble Radius", 30, 5, 75, 1, function(v) st.dribbleRadius = v; updRings() end)
    autodrib:Toggle("Show Counter / Dribble Range", "Red ring = counter range, blue ring = dribble range.", function(v)
        st.showRings = v
        updRings()
    end)
    for _, c in ipairs(counters) do createAutoCounter(c.name, c.key) end
    if not st.keybindSetup then
        st.keybindSetup = true
        local keyMap = {
            [Enum.KeyCode.Z] = {"toggleDribble", "Auto Dribble"},
            [Enum.KeyCode.X] = {"toggleCounter1", "Auto Counter (Move One)"},
            [Enum.KeyCode.C] = {"toggleCounter2", "Auto Counter (Move Two)"},
            [Enum.KeyCode.V] = {"toggleCounter3", "Auto Counter (Move Three)"},
            [Enum.KeyCode.N] = {"toggleCounter4", "Auto Counter (Move Four)"},
            [Enum.KeyCode.M] = {"toggleCounter5", "Auto Counter (Move Five)"},
            [Enum.KeyCode.L] = {"toggleTSpecial", "T Special"},
        }
        trackConn(UserInputService.InputBegan:Connect(function(input, gp)
            if gp or not st.keybindsEnabled then return end
            local mapping = keyMap[input.KeyCode]
            if mapping then
                local key, label = unpack(mapping)
                st[key] = not (st[key] or false)
                notify2(label, st[key] and "Enabled." or "Disabled.", 3)
                updcounterui()
            end
        end))
    end
    updcounterui()
end
do
    local autogoal = Tabs.ball:Folder("Auto Goal", "Blatant/Auto Goal Features.")
    autogoal:Label("Auto Goal: Instantly executes auto goal steps. Use in 5v5.")
    local function teamGoal(a, b)
        return player.Team == game:GetService("Teams"):FindFirstChild("A") and a or b
    end
    autogoal:Button("Isagi U-20 Goal", "Teleports to designated area for Isagi's U-20 auto goal.", function()
        local hrp = getRoot()
        if not hrp then return end
        hrp.CFrame = teamGoal(CFrame.new(-536,3,999), CFrame.new(-537,3,1549))
        task.wait(0.2); fireBase({{"skill3"}})
    end)
    autogoal:Button("Nagi Dream Goal", "Control move auto goal in flow.", function()
        local hrp = getRoot()
        if not hrp then return end
        local pos = teamGoal(Vector3.new(-459,3,862), Vector3.new(-611,3,1682))
        local rot = teamGoal(CFrame.identity, CFrame.Angles(0, math.rad(180), 0))
        hrp.CFrame = CFrame.new(pos) * rot
        task.wait(0.2)
        local hum = getHumanoid()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        task.wait(0.2); fireBase({{"skill2", true}})
    end)
    autogoal:Button("Barou Devour Goal", "Teleports behind two enemy players for Devour.", function()
        local enemyTeam = player.Team == game:GetService("Teams"):FindFirstChild("A")
            and game:GetService("Teams"):FindFirstChild("B") or game:GetService("Teams"):FindFirstChild("A")
        local enemies = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.Team == enemyTeam then enemies[#enemies+1] = p end
        end
        if #enemies < 2 then return end
        for i = #enemies, 2, -1 do
            local j = math.random(1, i); enemies[i], enemies[j] = enemies[j], enemies[i]
        end
        local function tpTo(tgt)
            local root = getRoot()
            local tr = tgt.Character and tgt.Character:FindFirstChild("HumanoidRootPart")
            if root and tr then root.CFrame = tr.CFrame end
        end
        tpTo(enemies[1]); task.wait(0.3)
        tpTo(enemies[2]); task.wait(0.3)
        local hrp = getRoot()
        if hrp then
            hrp.Position = teamGoal(Vector3.new(-625,3,925), Vector3.new(-588,3,1643))
        end
    end)
end
do
    local add = Tabs.fun:Folder("Fun", "Blatant/Fun Features.")
    local AnimationId = "rbxassetid://106978014114973"
    local safety      = Vector3.new(-540, 3, 1274)
    local invisState = { active = false, character = nil, humanoid = nil, animationTrack = nil }
    -- thin the pitch floor (local only) so the invis pose stays grounded
    local invisFloor
    local function prepFloor()
        if invisFloor then return invisFloor end
        pcall(function()
            local main = Workspace.map.map.sanam.main
            local sz = main.Size
            if sz.Y ~= 2 then
                main.Size = Vector3.new(sz.X, 2, sz.Z)
                main.Position += Vector3.new(0, (sz.Y - 2) / 2, 0)
            end
            invisFloor = main
        end)
        return invisFloor
    end
    local function clearInvisTrack()
        if invisState.animationTrack then
            invisState.animationTrack:Stop(); invisState.animationTrack:Destroy()
            invisState.animationTrack = nil
        end
    end
    local function startInvisibility()
        clearInvisTrack()
        if not invisState.humanoid then return end
        invisState.active = true
        prepFloor()
        local anim = Instance.new("Animation"); anim.AnimationId = AnimationId
        local track = invisState.humanoid:LoadAnimation(anim)
        track.Priority = Enum.AnimationPriority.Action4
        track.Looped = false; track:Play(0); track:AdjustSpeed(0)
        invisState.animationTrack = track
    end
    local function stopInvisibility()
        invisState.active = false
        clearInvisTrack()
        if invisState.humanoid then invisState.humanoid.CameraOffset = Vector3.zero end
    end
    trackConn(RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
        if not invisState.active or not invisState.humanoid or not invisState.character then return end
        invisState.humanoid.CameraOffset = Vector3.zero
        local root = invisState.character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if not Workspace:Raycast(root.Position, Vector3.new(0,-500,0)) then
            root.CFrame = CFrame.new(safety); return
        end
        local floor = invisFloor
        if floor and floor.Parent then
            local floorTop = floor.Position.Y + floor.Size.Y / 2
            if root.Position.Y > floorTop + 20 then
                local _, yaw = root.CFrame:ToOrientation()
                root.CFrame = CFrame.new(root.Position.X, floorTop + 3, root.Position.Z) * CFrame.Angles(0, yaw, 0)
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end)))
    trackConn(player.CharacterAdded:Connect(function(char)
        invisState.character = char
        invisState.humanoid  = char:WaitForChild("Humanoid", 5)
        if invisState.active then task.wait(0.1); startInvisibility() end
    end))
    if player.Character then
        invisState.character = player.Character
        invisState.humanoid  = player.Character:FindFirstChildOfClass("Humanoid")
    end
    add:Toggle("Invisibility V1 (Animation)", "Makes you almost fully invisible using an animation.", function(v)
        if v then startInvisibility() else stopInvisibility() end
    end)
    add:Button("Invisibility V2 (Clone)", "Almost fully invisible via cloning. Click Z to disable.", function()
        local enabled = true
        local charsfolder = Workspace:WaitForChild("characters", 10)
        if not charsfolder then return end
        local character = charsfolder:WaitForChild(player.Name, 15)
        if not character then return end
        if not character:FindFirstChild("Humanoid") or not character:FindFirstChild("HumanoidRootPart") then return end
        character.Archivable = true
        local characterroot = character:WaitForChild("HumanoidRootPart")
        characterroot.Transparency = 1
        local clone = character:Clone()
        if not clone then return end
        clone.Name = player.Name .. "_Ghost"; clone.Parent = Workspace
        for _, obj in ipairs(clone:QueryDescendants("BasePart, Decal, Texture, ShirtGraphic")) do
            if obj:IsA("BasePart") then
                obj.Transparency = (obj.Name == "HumanoidRootPart") and 1 or 0.4; obj.CanCollide = true
            else
                obj.Transparency = 0
            end
        end
        local cloneroot  = clone:WaitForChild("HumanoidRootPart", 5)
        local clonehum   = clone:WaitForChild("Humanoid", 5)
        if not cloneroot or not clonehum then clone:Destroy(); return end
        cloneroot.CFrame = character.HumanoidRootPart.CFrame + Vector3.new(0,5,0)
        clonehum.PlatformStand = false; clonehum.WalkSpeed = 75; clonehum.JumpPower = 50
        player.Character = clone
        Workspace.CurrentCamera.CameraSubject = clonehum
        local runanim = Instance.new("Animation"); runanim.AnimationId = "rbxassetid://90801998022970"
        local runtrack = clonehum:LoadAnimation(runanim); runtrack.Looped = true; runtrack.Priority = Enum.AnimationPriority.Movement
        local jumpanim = Instance.new("Animation"); jumpanim.AnimationId = "rbxassetid://80330677678466"
        local jumptrack = clonehum:LoadAnimation(jumpanim); jumptrack.Looped = false; jumptrack.Priority = Enum.AnimationPriority.Action
        local isrunning = false; local teleportconn, speedenforceconn
        local cloneConns = {}
        cloneConns[#cloneConns + 1] = UserInputService.InputBegan:Connect(function(input, gpe)
            if gpe or not enabled or input.KeyCode ~= Enum.KeyCode.Z then return end
            enabled = false
            if teleportconn then teleportconn:Disconnect() end
            if speedenforceconn then speedenforceconn:Disconnect() end
            for _, c in ipairs(cloneConns) do c:Disconnect() end
            player.Character = character
            Workspace.CurrentCamera.CameraSubject = character:FindFirstChild("Humanoid")
            if clone then clone:Destroy(); clone = nil end
            for _, part in ipairs(character:QueryDescendants("BasePart, Decal, Texture, ShirtGraphic")) do
                if part:IsA("BasePart") then
                    part.Transparency = (part.Name == "HumanoidRootPart") and 1 or 0; part.CanCollide = true
                else
                    part.Transparency = 0
                end
            end
            runtrack:Stop(0.2); jumptrack:Stop(0.2); isrunning = false
        end)
        teleportconn = RunService.Heartbeat:Connect(function()
            if not enabled or not cloneroot or not cloneroot.Parent or not characterroot or not characterroot.Parent then return end
            local cp = cloneroot.Position
            characterroot.CFrame = CFrame.new(cp - Vector3.new(0,15,0), cp)
        end)
        for _, part in ipairs(character:QueryDescendants("BasePart")) do
            part.Transparency = 1; part.CanCollide = false
        end
        speedenforceconn = RunService.RenderStepped:Connect(function()
            if not enabled or not clonehum or not clonehum.Parent then return end
            clonehum.WalkSpeed = 75; clonehum.JumpPower = 50
        end)
        cloneConns[#cloneConns + 1] = RunService.Heartbeat:Connect(function()
            if not enabled or not clonehum or not clonehum.Parent then return end
            local moving = clonehum.MoveDirection.Magnitude > 0.01
            local cs = clonehum:GetState()
            if moving and cs ~= Enum.HumanoidStateType.Jumping then
                if not isrunning then runtrack:Play(0.1); isrunning = true end
            else
                if isrunning then runtrack:Stop(0.3); isrunning = false end
            end
            if cs == Enum.HumanoidStateType.Jumping or cs == Enum.HumanoidStateType.Freefall then
                if not jumptrack.IsPlaying then jumptrack:Play(0.15) end
            elseif jumptrack.IsPlaying then jumptrack:Stop(0.2) end
        end)
        cloneConns[#cloneConns + 1] = player.CharacterRemoving:Connect(function()
            enabled = false
            if teleportconn then teleportconn:Disconnect() end
            if speedenforceconn then speedenforceconn:Disconnect() end
            for _, c in ipairs(cloneConns) do c:Disconnect() end
            runtrack:Stop(0); jumptrack:Stop(0); isrunning = false
            if clone then clone:Destroy() end
        end)
    end)
    local passingState = { InfiniteRangePassing = false, busy = false }
    local Camera = Workspace.CurrentCamera
    local keyToSkill = {
        [Enum.KeyCode.One]="skill1",[Enum.KeyCode.Two]="skill2",
        [Enum.KeyCode.Three]="skill3",[Enum.KeyCode.Four]="skill4",
    }
    local function getClosestPlayerToCursor()
        local mp = UserInputService:GetMouseLocation()
        local closest, closestD = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.Team == player.Team then
                local char = p.Character
                if not char then continue end
                local hum = char:FindFirstChild("Humanoid")
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 then
                    local sp, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        local d = (Vector2.new(sp.X, sp.Y) - mp).Magnitude
                        if d < closestD then closestD = d; closest = char end
                    end
                end
            end
        end
        return closest
    end
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or not passingState.InfiniteRangePassing or passingState.busy then return end
        if player.Team == game:GetService("Teams"):FindFirstChild("lobby") then return end
        local skillName = keyToSkill[input.KeyCode]
        if not skillName then return end
        local targetChar = getClosestPlayerToCursor()
        if not targetChar then return end
        passingState.busy = true
        ByteNetReliable:FireServer(BufBase, {{skillName, targetChar}})
        task.delay(0.1, function() passingState.busy = false end)
    end))
    add:Toggle("Infinite Range Passing", "Pass to closest teammate from anywhere.", function(v)
        passingState.InfiniteRangePassing = v
        notify("Infinite Pass", v and "Enabled." or "Disabled.", 5)
    end)
    add:Toggle("Auto Break Server (Demon's Contract)", "Kunigami: auto-resets on Demon's Contract.", function(v)
        genv.AutoBreakServerEnabled = v
        notify("Auto Break Server", v and "Enabled." or "Disabled.", 3)
        if genv.AutoBreakServerConnection then
            genv.AutoBreakServerConnection:Disconnect()
            genv.AutoBreakServerConnection = nil
        end
        genv.DemonContractActive = false
        if genv.AutoBreakServerCharConn then
            genv.AutoBreakServerCharConn:Disconnect()
            genv.AutoBreakServerCharConn = nil
        end
        if not v then return end
        local function hookChar(char)
            local animator = char:WaitForChild("Humanoid"):WaitForChild("Animator")
            if genv.AutoBreakServerConnection then
                genv.AutoBreakServerConnection:Disconnect()
            end
            genv.AutoBreakServerConnection = animator.AnimationPlayed:Connect(function(track)
                if not genv.AutoBreakServerEnabled or genv.DemonContractActive then return end
                if track.Animation and track.Animation.AnimationId == "rbxassetid://91509980165830" then
                    genv.DemonContractActive = true
                    task.delay(2, function()
                        genv.DemonContractActive = false
                        local cn = player.Character
                        if genv.AutoBreakServerEnabled and cn then
                            local h = cn:FindFirstChildOfClass("Humanoid")
                            if h then h.Health = 0 end
                        end
                    end)
                end
            end)
        end
        if player.Character then hookChar(player.Character) end
        genv.AutoBreakServerCharConn = player.CharacterAdded:Connect(hookChar)
    end)
    add:Button("Steal Screen Time (funny)", "Click Z to disable. Steals screen time.", function()
        local char   = player.Character
        local cam    = Workspace.CurrentCamera
        local stopped = false
        local ogPos  = player.Character.HumanoidRootPart.Position
        local incut, anim, bg, bp = false, nil, nil, nil
        local function CleanupFloat()
            if bg then bg:Destroy(); bg = nil end
            if bp then bp:Destroy(); bp = nil end
        end
        local keyConn = trackConn(UserInputService.InputBegan:Connect(function(key, gp)
            if gp then return end
            if key.KeyCode == Enum.KeyCode.Z then stopped = true end
        end))
        local con
        con = RunService.RenderStepped:Connect(function()
            if stopped then CleanupFloat(); con:Disconnect(); keyConn:Disconnect(); return end
            if char ~= player.Character then char = player.Character end
            local hum  = char:FindFirstChild("Humanoid")
            local root = char:FindFirstChild("HumanoidRootPart")
            if cam.CameraType == Enum.CameraType.Scriptable then
                if not incut then
                    anim = hum.Animator:LoadAnimation(ReplicatedStorage.emoteWiki.myanimefans.Animation)
                    anim.Looped = true; anim:Play(); anim:AdjustSpeed(4)
                    bg = Instance.new("BodyGyro"); bg.MaxTorque = Vector3.new(math.huge,math.huge,math.huge)
                    bg.P = 10000; bg.D = 500; bg.Parent = root
                    bp = Instance.new("BodyPosition"); bp.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
                    bp.P = 10000; bp.D = 500; bp.Parent = root
                end
                incut = true
                local tCF = cam.CFrame * CFrame.new(0,-1.3,-2.3) * CFrame.Angles(0, math.rad(180), 0)
                bp.Position = tCF.Position; bg.CFrame = tCF
            else
                if incut then
                    incut = false
                    if anim then anim:Stop() end
                    CleanupFloat()
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.CFrame = CFrame.new(ogPos)
                    root.AssemblyLinearVelocity = Vector3.zero
                end
                ogPos = root.Position
            end
        end)
    end)
    add:Button("Goalkeeper Anywhere (Rejoin To Disable.)", "GK side dashes instead.", function()
        notify("Goalkeeper Anywhere",
            "If you don't see GK animations, your executor doesn't support this.", 10,
            "ok fine", "aw man")
        local env = require(ReplicatedStorage.util.actionUtil)
        if hookfunction then hookfunction(env.checkGK, function() return true end) end
    end)
    add:Button("Shachoko GK Catch (Req. GK Position.)", "Almost impossible to score on as GK.", function()
        task.spawn(function() local ok, err = pcall(INLINE_MODULES.shachoko_gk); if not ok then warn("[Nexara] Shachoko GK: " .. tostring(err)) end end)
    end)
end
do
    local oth = Tabs.ball:Folder("Other Blatant", "Blatant/Other Blatant Features.")
    local blatantConn = nil
    local function setCollide(state)
        local m = Workspace:FindFirstChild("map")
        if not m then return end
        local gk = m:FindFirstChild("gkbarriar")
        local ag, bg = m:FindFirstChild("Agoal"), m:FindFirstChild("Bgoal")
        if gk then
            local a, b = gk:FindFirstChild("Abarriar"), gk:FindFirstChild("Bbarriar")
            if a then a.CanCollide = state end
            if b then b.CanCollide = state end
        end
        if ag then ag.CanCollide = state end
        if bg then bg.CanCollide = state end
    end
    oth:Toggle("Blatant Mode", "Removes collisions with goal boxes.", function()
        if blatantConn then blatantConn:Disconnect(); blatantConn = nil; setCollide(true)
            notify("Blatant Mode", "Disabled.", 3); return
        end
        local lastCollide = 0
        blatantConn = RunService.Heartbeat:Connect(function()
            if os.clock() - lastCollide < 0.25 then return end
            lastCollide = os.clock()
            setCollide(false)
        end)
        notify("Blatant Mode", "Enabled.", 3)
    end)
    local nostunEnabled = false
    local function applyNoStun()
        if not nostunEnabled then return end
        local h = getHumanoid()
        if h and h.WalkSpeed ~= 40 then h.WalkSpeed = 40 end
    end
    local nostunConn = nil
    oth:Toggle("No Stun", "Overrides stunned state so you can move.", function(v)
        nostunEnabled = v
        notify("No Stun", v and "Enabled" or "Disabled")
        if v and not nostunConn then
            applyNoStun()
            nostunConn = RunService.RenderStepped:Connect(applyNoStun)
        elseif not v and nostunConn then
            nostunConn:Disconnect(); nostunConn = nil
        end
    end)
    local brickSpamRunning = false
    oth:Toggle("Spam Brick Sound (5v5 + GK Only.)", "Self explanatory.", function(state)
        brickSpamRunning = state
        notify("Brick Spam", state and "Enabled." or "Disabled.", 3)
        if not state then return end
        task.spawn(function()
            local char = player.Character
            local root = char:WaitForChild("HumanoidRootPart")
            local tn   = player.Team and player.Team.Name
            local targetPos = tn == "A" and Vector3.new(-510,3,1706) or Vector3.new(-559,3,843)
            while brickSpamRunning do
                root.CFrame = CFrame.new(targetPos); task.wait(0.1)
                fireBase({{"kick", 27, false, vector.create(0,1,0)}}); task.wait(0.05)
            end
        end)
    end)
end
do
    if not Workspace:FindFirstChild("ddddegrdgdhgrgtedrhgdrtg") then
        local p = Instance.new("Part"); p.Name = "ddddegrdgdhgrgtedrhgdrtg"
        p.Size = Vector3.new(1000,1,1000); p.Transparency = 1; p.Anchored = true
        p.CanCollide = true; p.Position = Vector3.new(5000,750,5000); p.Parent = Workspace
    end
    local murder = Tabs.fun:Folder("This Isn't Soccer Anymore", "Blatant/''This Isn't Soccer Anymore''! Features.")
    murder:Label("Evil Features: You Are Killing People In A Soccer Match??")
    local attackmode = "KILL, KILL, KILL!"
    local youareamurderer = false
    local connection = nil
    murder:Button("Evil Info", "Instructions.", function()
        notify("Evil Info", "KILL, KILL, KILL! will kill the victim.", 10)
        task.wait(0.5)
        notify("Evil Info", "New Commentator! will send the victim to the commentator box.", 10)
    end)
    local grabz_set = {
        ["rbxassetid://123994829903056"]=true,["rbxassetid://73092083880817"]=true,
        ["rbxassetid://114866946968143"]=true,["rbxassetid://88690614253524"]=true,
        ["rbxassetid://107389719253201"]=true,["rbxassetid://133382731392749"]=true,
    }
    local modePositions = {
        ["KILL, KILL, KILL!"]= Vector3.new(5000,760,5000),
        ["New Commentator?"]  = Vector3.new(-6,2,3237),
        PrisonA               = Vector3.new(-512,3,1731),
        PrisonB               = Vector3.new(-558,3,816),
    }
    local function killthemNOW()
        if connection then connection:Disconnect(); connection = nil end
        local character = player.Character
        if not character then return end
        local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
        if not humanoid then return end
        connection = humanoid.AnimationPlayed:Connect(function(animTrack)
            if not youareamurderer then return end
            if not grabz_set[animTrack.Animation and animTrack.Animation.AnimationId] then return end
            local root = character:FindFirstChild("HumanoidRootPart")
            if not root then return end
            local originalCF = root.CFrame
            task.wait(0.2)
            local targetPos = modePositions[attackmode]
            if not targetPos then return end
            local isAnimPlaying = true
            local teleportLoop = RunService.Heartbeat:Connect(function()
                if isAnimPlaying and root and root.Parent then root.CFrame = CFrame.new(targetPos) end
            end)
            local killConn
            killConn = animTrack.Stopped:Connect(function()
                if killConn then killConn:Disconnect() end
                isAnimPlaying = false
                if teleportLoop then teleportLoop:Disconnect() end
                if root and root.Parent then root.CFrame = originalCF end
            end)
            task.delay(10, function()
                if killConn then killConn:Disconnect() end
                if teleportLoop then teleportLoop:Disconnect() end
                isAnimPlaying = false
            end)
        end)
    end
    murder:Toggle("THIS ISN'T SOCCER ANYMORE!", "Devour the victim during grab moves.", function(state)
        youareamurderer = state
        notify("evil ass soccer mode",
            state and "you're a dead man!! im sending you straight to hell!"
                or "you're a good man arthur morgan.", 4)
        if state and player.Character then killthemNOW() end
    end)
    murder:Dropdown("Attack Method", {"KILL, KILL, KILL!", "New Commentator?", "PrisonA", "PrisonB"}, function(v)
        attackmode = v; notify("Attack Method", "Attack Method: " .. attackmode, 3)
    end)
    trackConn(player.CharacterAdded:Connect(function()
        if connection then connection:Disconnect(); connection = nil end
        task.wait(1)
        if youareamurderer then killthemNOW() end
    end))
    if player.Character then task.spawn(killthemNOW) end
end
do
    local th = Tabs.ball:Folder("Trap Helper", "Blatant/Trap Helper.")
    th:Label("Trap Helper: Automatically moves toward ball during trap moves.")
    local trapAnims_set = {
        ["rbxassetid://73387016994281"]=true,["rbxassetid://101043441232233"]=true,
        ["rbxassetid://96593185131882"]=true,["rbxassetid://116422938520670"]=true,
        ["rbxassetid://90734196141468"]=true,["rbxassetid://85349589701503"]=true,
        ["rbxassetid://120351399679118"]=true,
    }
    local trapState = {
        enabled = false, detected = false, armTime = 0,
        active = false, track = nil, ball = nil, conn = nil, alignOri = nil,
    }
    local armWindow  = 0.35
    local trapMaxDist= 50
    local trapSpeed  = 50
    local function cleanupTrap()
        if trapState.conn then trapState.conn:Disconnect(); trapState.conn = nil end
        trapState.active = false; trapState.track = nil; trapState.ball = nil
        if trapState.alignOri then trapState.alignOri:Destroy(); trapState.alignOri = nil end
    end
    local function startLerpToBall(hrp, ball, track)
        if (ball.Position - hrp.Position).Magnitude > trapMaxDist then return end
        trapState.ball = ball; trapState.track = track; trapState.active = true
        if trapState.alignOri then trapState.alignOri:Destroy() end
        local ao = Instance.new("AlignOrientation"); ao.Name = "TrapFaceAlign"
        ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
        ao.Attachment0 = hrp:FindFirstChild("RootAttachment") or Instance.new("Attachment", hrp)
        ao.RigidityEnabled = false; ao.MaxTorque = 20000; ao.Responsiveness = 1000; ao.Parent = hrp
        trapState.alignOri = ao
        if trapState.conn then trapState.conn:Disconnect() end
        trapState.conn = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function(dt)
            if not trapState.track or not trapState.track.IsPlaying then cleanupTrap(); return end
            if not trapState.ball or not trapState.ball.Parent then cleanupTrap(); return end
            local cur = hrp.Position; local tgt = trapState.ball.Position - Vector3.new(0,3,0)
            local dir = tgt - cur; local dist = dir.Magnitude
            if dist > trapMaxDist or dist < 0.5 then cleanupTrap(); return end
            local move = dir.Unit * (trapSpeed * dt)
            hrp.CFrame = CFrame.new(cur + move) * hrp.CFrame.Rotation
            local ballFlat = Vector3.new(trapState.ball.Position.X, hrp.Position.Y, trapState.ball.Position.Z)
            if trapState.alignOri then trapState.alignOri.CFrame = CFrame.lookAt(hrp.Position, ballFlat) end
        end))
        track.Stopped:Connect(cleanupTrap)
    end
    local function hookTraps(char)
        local animator = char:WaitForChild("Humanoid"):WaitForChild("Animator")
        local hrp = char:WaitForChild("HumanoidRootPart")
        trackConn(animator.AnimationPlayed:Connect(function(track)
            if not trapState.enabled or not track.Animation then return end
            if not trapAnims_set[track.Animation.AnimationId] then return end
            if os.clock() < trapState.armTime then return end
            trapState.detected = true
            task.delay(0.05, function()
                if track.IsPlaying then
                    local ball = getBall()
                    if ball then startLerpToBall(hrp, ball, track) end
                end
            end)
        end))
    end
    if player.Character then task.spawn(hookTraps, player.Character) end
    trackConn(player.CharacterAdded:Connect(hookTraps))
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local code = input.KeyCode.Value
        if code < Enum.KeyCode.One.Value or code > Enum.KeyCode.Five.Value then return end
        if trapState.active then return end
        trapState.armTime = os.clock(); trapState.detected = false
        task.delay(armWindow, function()
            if not trapState.detected then return end
            local char = player.Character; if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
            local ball = getBall()
            if ball then
                local tracks = char.Humanoid.Animator:GetPlayingAnimationTracks()
                for _, track in ipairs(tracks) do
                    if track.Animation and trapAnims_set[track.Animation.AnimationId] then
                        startLerpToBall(hrp, ball, track); break
                    end
                end
            end
        end)
    end))
    th:Toggle("Trap Helper", function(state)
        trapState.enabled = state
        notify("Trap Helper", state and "Enabled." or "Disabled.", 1)
    end)
    th:Slider("Trap Helper Max Distance", 50, 50, 200, 1, function(v) trapMaxDist = v end)
    th:Slider("Trap Helper Speed", 50, 50, 1000, 1, function(v) trapSpeed = v end)
end
do
    local d = Tabs.ball:Folder("Distance Move Buffs", "Blatant/Distance Move Buffs.")
    d:Label("Distance Move Buffs: Buffs movement-based moves.")
    local DashConfigs = {
        Tackle         = { animId="rbxassetid://109744655458082", sliderVar="tackleDist",    duration=0.4,  cooldown=0.15, wait=0 },
        Rush           = { animId="rbxassetid://79394729551302",  sliderVar="rushDist",      duration=0.4,  cooldown=0.15, wait=0.15 },
        GKDash         = { animId="rbxassetid://90537955276413",  sliderVar="gkDist",        duration=0.55, cooldown=0.15, wait=0.05 },
        Naruhaya       = { animId="rbxassetid://82240286756891",  sliderVar="naruhayaDist",  duration=0.45, cooldown=0.15, wait=0.33 },
        Raumdeuter     = { animIds={["rbxassetid://81582265162782"]=true}, sliderVar="raumDist", duration=0.55, cooldown=0.15, wait=0.1 },
        DraconicRush   = { animId="rbxassetid://95359966795185",  sliderVar="dracDist",      duration=0.625,cooldown=0.15, wait=0.175 },
        StepOvers      = { animId="rbxassetid://84063609284472",  sliderVar="stepDist",      duration=0.15, cooldown=0.15, wait=1.275 },
        KaiserOffBall  = { animId="rbxassetid://110660551661470", sliderVar="kaiserDist",    duration=0.55, cooldown=0.15, wait=0.15 },
        OcclusionBreak = { animId="rbxassetid://116181317759538", sliderVar="occlusionDist", duration=1.0,  cooldown=0.15, wait=0.2 },
        DivingHeader   = { animId="rbxassetid://91506202951715",  sliderVar="divingDist",    duration=0.35, cooldown=0.15, wait=0.05 },
        ReflexTackle   = { animId="rbxassetid://113088324958896", sliderVar="reflexDist",    duration=0.2,  cooldown=0.15, wait=0 },
        RazorBreak     = {
            animIds={
                ["rbxassetid://131681055843039"]="Front",["rbxassetid://114963791456755"]="Left",
                ["rbxassetid://115966658644919"]="Right",["rbxassetid://122404546980503"]="Back",
                ["rbxassetid://70754845580062"]="RightBack",["rbxassetid://128061536134952"]="LeftBack",
                ["rbxassetid://71501932579824"]="FrontRight",["rbxassetid://96632954418440"]="FrontLeft",
                ["rbxassetid://70397727954557"]="Front",["rbxassetid://131196726012273"]="Front",
            },
            sliderVar="razorDist", duration=0.35, cooldown=0.15, wait=0.1, isDirectional=true,
        },
        CutIn          = { animIds={["rbxassetid://71217538180364"]=true,["rbxassetid://87853371514282"]=true}, sliderVar="dragDist",    duration=1.0,  cooldown=0.15, wait=0.2 },
        HeroInstinct   = { animId="rbxassetid://82417661349987",  sliderVar="instinctDist",  duration=1.25, cooldown=0.15, wait=0.33 },
        CloseQuarterDribble={ animId="rbxassetid://94171465685487",sliderVar="quarterDist",  duration=2.25, cooldown=0.15, wait=0.18 },
        SpeedyTurn     = { animId="rbxassetid://109145068926350", sliderVar="speedyDist",    duration=0.7,  cooldown=0.15, wait=0.05 },
        Fetch          = { animId="rbxassetid://110734304480469", sliderVar="fetchDist",     duration=0.525,cooldown=0.15, wait=0.125 },
        GoGo           = { animId="rbxassetid://111297568709238", sliderVar="gogoDist",      duration=0.35, cooldown=0.15, wait=0.55 },
        GuardDog       = { animId="rbxassetid://111439544531399", sliderVar="guardDist",     duration=0.35, cooldown=0.15, wait=0.1 },
        ZombieDribble  = { animId="rbxassetid://102294508090597", sliderVar="zombDist",      duration=1.7,  cooldown=0.15, wait=0.15 },
        Creative       = { animId="rbxassetid://77926234700416",  sliderVar="creativeDist",  duration=0.2,  cooldown=0.15, wait=0.85 },
        GlacialCut     = { animId="rbxassetid://116769918041530", sliderVar="glacialDist",   duration=0.5,  cooldown=0.15, wait=0.425 },
        Beautiful      = { animIds={["rbxassetid://132788854309681"]=true,["rbxassetid://138985718053619"]=true}, sliderVar="beautifulDist", duration=0.3, cooldown=0.15, wait=0 },
        ControlVar     = { animId="rbxassetid://77370115011368",  sliderVar="controlVarDist",duration=0.3,  cooldown=0.15, wait=0.1 },
        Corvine        = { animId="rbxassetid://79459013513539",  sliderVar="corvineDist",   duration=0.4,  cooldown=0.15, wait=1.1 },
        Kusarigama     = { animId="rbxassetid://84772583028665",  sliderVar="kusarDist",     duration=0.55, cooldown=0.15, wait=0 },
        ShadowStep     = { animIds={["rbxassetid://133810381664491"]=true,["rbxassetid://139230259021390"]=true}, sliderVar="shadowDist", duration=0.3, cooldown=0.15, wait=0 },
        SilentSteal    = { animId="rbxassetid://89782964116671",  sliderVar="silentDist",    duration=0.55, cooldown=0.15, wait=0.1 },
        NutmegReflex   = { animId="rbxassetid://73266865968554",  sliderVar="reflexNutmegDist",duration=0.25,cooldown=0.15,wait=0.05 },
        TwinSteps      = { animId="rbxassetid://106299517516303", sliderVar="twinStepsDist", duration=0.15, cooldown=0.15, wait=1.75 },
        KingsPath      = { animId="rbxassetid://73560885704292",  sliderVar="kingsDist",     duration=1.175,cooldown=0.15, wait=0.4 },
        MachCutIn      = { animIds={["rbxassetid://133945265328817"]=true,["rbxassetid://88448030655006"]=true}, sliderVar="machDist", duration=0.15, cooldown=0.15, wait=0.625 },
        GoldenZone     = { animId="rbxassetid://132426354821688", sliderVar="goldenDist",    duration=2.0,  cooldown=0.15, requiresBall=true, wait=0.15 },
        Devour         = { animId="rbxassetid://117921992582675", sliderVar="devourMaxDist", speed=150, cooldown=0.15, isUnlimited=true, wait=0.2 },
    }
    local Distances = {}
    for _, cfg in pairs(DashConfigs) do Distances[cfg.sliderVar] = 0 end
    local dashEnabled = false
    local ActiveDashes = {}
    local cachedHRP   = nil
    local renderConn  = nil
    local ZERO        = Vector3.zero
    local DEFAULT_DIR = Vector3.new(0,0,1)
    local DirectionOffsets = {
        Front=Vector3.new(0,0,1),Back=Vector3.new(0,0,-1),
        Left=Vector3.new(-1,0,0),Right=Vector3.new(1,0,0),
        FrontLeft=Vector3.new(-1,0,1).Unit,FrontRight=Vector3.new(1,0,1).Unit,
        LeftBack=Vector3.new(-1,0,-1).Unit,RightBack=Vector3.new(1,0,-1).Unit,
    }
    local updateDashes = LPH_NO_VIRTUALIZE(function(dt)
        for i = #ActiveDashes, 1, -1 do
            local dash = ActiveDashes[i]
            local hrp  = dash.hrp
            if not hrp or not hrp.Parent then table.remove(ActiveDashes, i); continue end
            local step = dash.cfg.isUnlimited and (dash.speed * dt)
                or math.min(dash.speed * dt, dash.remaining)
            local moveDir
            if dash.isDirectional then
                local baseLook = hrp.CFrame.LookVector
                local right = baseLook:Cross(Vector3.new(0,1,0))
                local offset = dash.offset
                moveDir = (right * -offset.X + baseLook * offset.Z).Unit
            else
                local look = hrp.CFrame.LookVector
                moveDir = Vector3.new(look.X, 0, look.Z).Unit
                if moveDir.Magnitude < 0.01 then moveDir = DEFAULT_DIR end
            end
            local newPos = hrp.Position + moveDir * step
            hrp.CFrame = CFrame.new(newPos.X, hrp.Position.Y, newPos.Z) * CFrame.new(ZERO, moveDir)
            dash.remaining -= step
            if dash.remaining <= 0 then table.remove(ActiveDashes, i) end
        end
        if #ActiveDashes == 0 and renderConn then renderConn:Disconnect(); renderConn = nil end
    end)
    local function startUpdateIfNeeded()
        if not renderConn and #ActiveDashes > 0 then
            renderConn = RunService.RenderStepped:Connect(updateDashes)
        end
    end
    local function startDash(hrp, cfg, track, directionName)
        local dist = Distances[cfg.sliderVar]
        if dist <= 0 then return end
        task.delay(cfg.wait or 0, function()
            if not hrp or not hrp.Parent then return end
            local dash = { hrp=hrp, remaining=dist, cfg=cfg, isDirectional=cfg.isDirectional==true }
            if dash.isDirectional and directionName then
                dash.offset = DirectionOffsets[directionName] or Vector3.new(0,0,1)
            end
            if cfg.isUnlimited then
                dash.remaining = math.huge; dash.speed = cfg.speed
                if track then
                    local sc; sc = track.Stopped:Connect(function()
                        dash.remaining = 0; if sc then sc:Disconnect() end
                    end)
                end
            else
                dash.speed = dist / cfg.duration
            end
            table.insert(ActiveDashes, dash); startUpdateIfNeeded()
        end)
    end
    local animIndex = {}
    local function addIndex(id, cfg, directionName)
        local list = animIndex[id]
        if not list then list = {}; animIndex[id] = list end
        list[#list+1] = { cfg = cfg, dir = directionName }
    end
    for _, cfg in pairs(DashConfigs) do
        if cfg.animId then addIndex(cfg.animId, cfg, nil) end
        if cfg.animIds then
            for id, v in pairs(cfg.animIds) do
                addIndex(id, cfg, cfg.isDirectional and v or nil)
            end
        end
    end
    local function onAnimationPlayed(track)
        if not dashEnabled or not track.Animation then return end
        local list = animIndex[track.Animation.AnimationId]
        if not list or not cachedHRP or not cachedHRP.Parent then return end
        for _, m in ipairs(list) do
            local cfg = m.cfg
            if cfg.requiresBall and not cachedHRP.Parent:FindFirstChild("Ball") then continue end
            startDash(cachedHRP, cfg, track, m.dir)
        end
    end
    local function setupDashChar(char)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        local animator = hum:WaitForChild("Animator", 5)
        if not animator then return end
        cachedHRP = char:WaitForChild("HumanoidRootPart", 5)
        if not cachedHRP then return end
        trackConn(animator.AnimationPlayed:Connect(onAnimationPlayed))
    end
    if player.Character then task.spawn(setupDashChar, player.Character) end
    trackConn(player.CharacterAdded:Connect(setupDashChar))
    local dashToggle = d:Toggle("Movement Buffs", "Turns All Distance Move Buffs On / Off.", function(on)
        dashEnabled = on
        if not on then
            table.clear(ActiveDashes)
            if renderConn then renderConn:Disconnect(); renderConn = nil end
        end
        notify("Movement Buffs", on and "Enabled." or "Disabled.", 1)
    end)
    function Shared.toggleMovementBuffs()
        if dashToggle and dashToggle.Set then pcall(dashToggle.Set, not dashEnabled) end
    end
    local dashBindKey = nil
    d:Textbox("Movement Buffs Keybind", "Enter Key (Example: G, B, LeftAlt). Blank Or None Unbinds.", function(v)
        local key = parseKey(v)
        if key == nil then
            notify("Movement Buffs Keybind", "Invalid Key: '" .. tostring(v) .. "'. Bind Was Not Bound.", 3)
            return
        end
        dashBindKey = key or nil
        notify("Movement Buffs Keybind", key and ("Bind Set To: " .. key.Name .. ".") or "Bind Is Currently Unbound.", 2)
    end)
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or not dashBindKey or input.KeyCode ~= dashBindKey then return end
        Shared.toggleMovementBuffs()
    end))
    local function slider(label, max, key)
        d:Slider(label, 0, 0, max, 1, function(v) Distances[key] = v end)
    end
    d:Label("Universal Movement Buffs.")
    slider("Tackle Distance", 75, "tackleDist")
    slider("Rush Distance", 75, "rushDist")
    slider("GK Front Dive Distance", 75, "gkDist")
    d:Label("Isagi."); slider("Naruhaya Footwork Distance", 200, "naruhayaDist")
    d:Label("NEL Isagi."); slider("Raumdeuter Distance", 200, "raumDist")
    d:Label("Shidou."); slider("Draconic Rush Distance", 200, "dracDist")
    d:Label("Bachira."); slider("Step Overs Distance", 200, "stepDist")
    d:Label("Kaiser."); slider("Off The Ball Distance", 200, "kaiserDist")
    d:Label("Rin."); slider("Occlusion Break Distance", 200, "occlusionDist")
    d:Label("Gagamaru."); slider("Diving Header Distance", 125, "divingDist")
    d:Label("Aiku."); slider("Reflex Tackle Distance", 125, "reflexDist")
    d:Label("Yukimiya."); slider("Razor Break Distance", 35, "razorDist"); slider("Drag Scissors Distance", 100, "dragDist")
    d:Label("Kunigami."); slider("Hero's Instinct Distance", 300, "instinctDist")
    d:Label("Don Lorenzo."); slider("Zombie Dribble Distance", 250, "zombDist")
    d:Label("Sae."); slider("Beautiful Destruction Distance", 33, "beautifulDist"); slider("Beautiful Destruction: Side Variant Distance", 25, "creativeDist"); slider("Nutmeg: Reflex Distance", 50, "reflexNutmegDist")
    d:Label("Barou."); slider("King's Path Distance", 750, "kingsDist"); slider("DEVOUR. Distance", 500, "devourMaxDist")
    d:Label("Nagi."); slider("Control Distance (Ground Variant)", 30, "controlVarDist")
    d:Label("Chigiri."); slider("Mach Cut-In Distance", 200, "machDist"); slider("Golden Zone Distance (Req. Ball)", 400, "goldenDist")
    d:Label("Reo."); slider("Twin Steps Distance", 75, "twinStepsDist")
    d:Label("Hiori."); slider("Glacial Cut (Variant: Forward) Distance", 175, "glacialDist")
    d:Label("Kurona."); slider("Close Quarter Dribble Distance", 250, "quarterDist"); slider("Go-Go! Distance", 100, "gogoDist"); slider("Guard Dog Distance", 100, "guardDist"); slider("Speedy Turn Distance", 250, "speedyDist"); slider("Fetch Distance", 100, "fetchDist")
    d:Label("Karasu."); slider("Silent Steal Distance", 125, "silentDist"); slider("Corvine Distance", 100, "corvineDist")
    d:Label("Otoya."); slider("Kusarigama Distance", 75, "kusarDist"); slider("Shadow Step Distance", 50, "shadowDist")
end
do
    local autoact = Tabs.assist:Folder("Auto Activate", "Silent/Auto Activate Features.")
    autoact:Label("Auto Activate: activates move when ball within range.")
    local aas = {
        distance = 10, toggleState = false, autoT = false,
        autoAerialCombo = false, moveNumber = 1, mode = "Hold", minHeight = 0,
        db = true, useBindHeld = false, bindKey = nil, toggleObj = nil,
    }
    local VIM = game:GetService("VirtualInputManager")
    local coreGui = game:GetService("CoreGui")
    aas.toggleObj = autoact:Toggle("Auto Activate", "Toggles the feature on.", function(v) aas.toggleState = v end)
    autoact:Textbox("Auto Activate Bind", "Enter Key (Example: E, Q, LeftAlt). Blank Or None Unbinds.", function(v)
        local key = parseKey(v)
        if key == false then
            aas.bindKey = nil; notify("Auto Activate Bind", "Bind Is Currently Unbound.", 1)
        elseif key then
            aas.bindKey = key; notify("Auto Activate Bind", "Bind Set To: " .. key.Name .. ".", 2)
        else
            notify("Auto Activate Bind", "Invalid Key: '" .. tostring(v) .. "'. Bind Was Not Bound.", 3)
        end
    end)
    autoact:Toggle("Auto Activate On Bind Held", "Only runs while the bind key is held down.", function(v)
        aas.useBindHeld = v
        notify("Auto Activate On Bind Held", v and "Enabled." or "Disabled.", 1)
    end)
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.UserInputType == Enum.UserInputType.MouseButton2 then
            if aas.mode == "Hold" then aas.db = false else aas.db = not aas.db end
        end
        if aas.bindKey and input.KeyCode == aas.bindKey and not aas.useBindHeld and aas.toggleObj then
            pcall(aas.toggleObj.Set, not aas.toggleState)
            notify("Auto Activate", aas.toggleState and "Enabled." or "Disabled.", 1)
        end
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input, gp)
        if gp then return end
        if input.UserInputType == Enum.UserInputType.MouseButton2 and aas.mode == "Hold" then aas.db = true end
    end))
    autoact:Toggle("Auto Press T", "Automatically presses T / T-Special when ball in range.", function(v) aas.autoT = v end)
    autoact:Textbox("Auto Activate Move Number", "Example: 1, 2, 3, 4, 5, or T.", function(v)
        local clean = tostring(v):gsub("%s+",""):upper()
        if clean == "T" then aas.moveNumber = "T"
        else local n = tonumber(clean); if n and n <= 5 and n > 0 then aas.moveNumber = n end end
    end)
    autoact:Slider("Auto Activate Distance", 10, 3, 70, 0.5, function(v) aas.distance = v end)
    autoact:Slider("Auto Activate Ball Height", 0, 0, 50, 0.5, function(v) aas.minHeight = v end)
    autoact:Dropdown("Auto Activate Mode", {"Hold", "Toggle"}, function(v)
        aas.mode = v; notify("Auto Activate Mode", "Current Mode: " .. v, 3)
    end)
    local lastAct, actGui = 0, nil
    trackConn(RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
        local heldOk = not aas.useBindHeld or (aas.bindKey ~= nil and UserInputService:IsKeyDown(aas.bindKey))
        if not aas.toggleState or not heldOk or aas.db then
            if actGui then actGui:Destroy(); actGui = nil end
            return
        end
        if os.clock() - lastAct < 0.1 then return end
        if not (actGui and actGui.Parent) then
            local gui = Instance.new("ScreenGui"); gui.Name = "AutoActGui"; actGui = gui
            local dot = Instance.new("Frame"); dot.Name = "IndicatorDot"
            dot.Size = UDim2.new(0,20,0,20); dot.Position = UDim2.new(0,20,1,-40)
            dot.BackgroundColor3 = Color3.fromRGB(0,255,0); dot.BorderSizePixel = 0; dot.Parent = gui
            local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(1,0); corner.Parent = dot
            gui.Parent = coreGui
        end
        local hrp = getRoot(); if not hrp then return end
        local ball = getBall(); if not ball then return end
        if (hrp.Position - ball.Position).Magnitude > aas.distance then return end
        if aas.minHeight > 0 then
            local relH = ball.Position.Y - (hrp.Position.Y - 2)
            if relH < aas.minHeight then return end
        end
        local move     = aas.moveNumber
        local isKeyT   = tostring(move):upper() == "T"
        local skillName= isKeyT and "Tspecialer" or ("skill" .. tostring(move))
        lastAct = os.clock()
        fireBase({{skillName}})
        if isKeyT or aas.autoT then
            task.spawn(function()
                pcall(function()
                    VIM:SendKeyEvent(true, Enum.KeyCode.T, false, game)
                    task.wait(0.03)
                    VIM:SendKeyEvent(false, Enum.KeyCode.T, false, game)
                end)
            end)
        end
    end)))
    Shared.toggleOffs[#Shared.toggleOffs + 1] = function()
        if actGui then actGui:Destroy(); actGui = nil end
    end
end
do
    local autoline = Tabs.team:Folder("Auto Line Up", "Silent/Auto Line Up Features.")
    autoline:Label("Auto Line Ups: Helps You Aim At Certain Areas.")
    local cam       = Workspace.CurrentCamera
    local localChar = player.Character
    local localHRP  = localChar and localChar:FindFirstChild("HumanoidRootPart")
    local localHum  = localChar and localChar:FindFirstChildOfClass("Humanoid")
    local padCount, targetCount = 0, 0
    local lineupBind   = Enum.UserInputType.MouseButton2
    local camLockConn  = nil
    local activeTarget = nil
    local lineupLockActive = false
    local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local currentLineupMode = "Freeze"
    local function updateCharRefs(char)
        localChar = char
        localHRP  = char:WaitForChild("HumanoidRootPart")
        localHum  = char:WaitForChild("Humanoid")
    end
    if player.Character then updateCharRefs(player.Character) end
    trackConn(player.CharacterAdded:Connect(updateCharRefs))
    local function lineupHeld()
        if lineupBind.EnumType == Enum.KeyCode then return UserInputService:IsKeyDown(lineupBind) end
        return UserInputService:IsMouseButtonPressed(lineupBind)
    end
    local resetLineupPhysics, applyLineupMode, stopCamLock
    autoline:Dropdown("Lineup Mode", {"Freeze", "Slowness"}, function(v)
        currentLineupMode = v
        if lineupLockActive then applyLineupMode() else resetLineupPhysics() end
    end)
    autoline:Textbox("Lineup Lock Bind", "Enter Key (Example: E, Q, LeftAlt, m1, m2, m3). Blank Or None Resets To M2.", function(v)
        local key = parseKey(v, true)
        if key == false then
            lineupBind = Enum.UserInputType.MouseButton2
            notify("Lineup Lock Bind", "Reset to Right Mouse Button (M2).", 2)
        elseif key then
            lineupBind = key
            notify("Lineup Lock Bind", "Bind Set To: " .. key.Name .. ".", 2)
        else
            notify("Lineup Lock Bind", "Invalid Key: '" .. tostring(v) .. "'. Bind not changed.", 3)
        end
        stopCamLock()
        if lineupLockActive then lineupLockActive = false; resetLineupPhysics() end
    end)
    local function pad(pos, color)
        padCount += 1
        local p = Instance.new("Part"); p.Name = "pad"..padCount; p.Size = Vector3.new(4,4,4)
        p.Position = pos; p.Transparency = 0.65; p.Anchored = true; p.CanCollide = false
        p.Color = color; p.Material = Enum.Material.SmoothPlastic; p.Parent = Workspace
    end
    local function target(pos, color)
        targetCount += 1
        local t = Instance.new("Part"); t.Name = "target"..targetCount
        t.Shape = Enum.PartType.Ball; t.Size = Vector3.new(7,7,7)
        t.Position = pos; t.Anchored = true; t.CanCollide = false
        t.Color = color; t.Material = Enum.Material.Neon; t.Parent = Workspace
    end
    local function clearLineups()
        for i = 1, padCount do local p = Workspace:FindFirstChild("pad"..i); if p then p:Destroy() end end
        for i = 1, targetCount do local t = Workspace:FindFirstChild("target"..i); if t then t:Destroy() end end
        padCount = 0; targetCount = 0
    end
    local padParams = RaycastParams.new()
    padParams.FilterType = Enum.RaycastFilterType.Exclude
    local function getPadUnder()
        if not localHRP then return nil end
        padParams.FilterDescendantsInstances = {localChar}
        local params = padParams
        local result = Workspace:Raycast(localHRP.Position, Vector3.new(0,-6,0), params)
        return result and result.Instance.Name:match("^pad(%d+)$")
    end
    local function startCamLock(targetPart)
        activeTarget = targetPart
        if camLockConn then camLockConn:Disconnect() end
        camLockConn = RunService.RenderStepped:Connect(function()
            if not activeTarget then
                if camLockConn then camLockConn:Disconnect(); camLockConn = nil end; return
            end
            cam.CFrame = CFrame.new(cam.CFrame.Position, activeTarget.Position)
        end)
    end
    function stopCamLock()
        activeTarget = nil
        if camLockConn then camLockConn:Disconnect(); camLockConn = nil end
    end
    function resetLineupPhysics()
        if localHum then localHum.WalkSpeed = 30 end
    end
    function applyLineupMode()
        if localHum then localHum.WalkSpeed = currentLineupMode == "Freeze" and 0 or 5 end
    end
    local function releaseLineup()
        if not lineupLockActive then return end
        lineupLockActive = false
        resetLineupPhysics()
        stopCamLock()
    end
    if isMobile then
        trackConn(RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if not localHRP or (padCount == 0 and not activeTarget) then return end
            if not (localChar and localChar:FindFirstChild("Ball")) then
                if activeTarget then stopCamLock() end
                return
            end
            local pi = getPadUnder()
            if pi then
                local tp = Workspace:FindFirstChild("target"..pi)
                if tp and activeTarget ~= tp then startCamLock(tp) end
            else if activeTarget then stopCamLock() end end
        end)))
    else
        trackConn(RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if padCount == 0 and not lineupLockActive then return end
            if not lineupHeld() or not localHRP or not localHum then releaseLineup(); return end
            local pi = getPadUnder()
            if not pi then releaseLineup(); return end
            local tp = Workspace:FindFirstChild("target"..pi)
            if not tp then releaseLineup(); return end
            lineupLockActive = true
            if activeTarget ~= tp then startCamLock(tp) end
            applyLineupMode()
        end)))
    end
    Shared.toggleOffs[#Shared.toggleOffs + 1] = function()
        releaseLineup()
        stopCamLock()
    end
    local RED=Color3.fromRGB(255,0,0); local ORANGE=Color3.fromRGB(255,128,0)
    local YELLOW=Color3.fromRGB(255,255,0); local GREEN=Color3.fromRGB(0,255,0)
    local BLUE=Color3.fromRGB(0,0,255); local PURPLE=Color3.fromRGB(128,0,255)
    local MAGENTA=Color3.fromRGB(255,0,255); local LIME=Color3.fromRGB(128,255,0)
    local BROWN=Color3.fromRGB(120,72,0); local WHITE=Color3.fromRGB(255,255,255)
    local BLACK=Color3.fromRGB(0,0,0); local PINK=Color3.fromRGB(255,182,193)
    local LAVENDER=Color3.fromRGB(147,112,219)
    local function lineupToggle(label, desc, colors, data, firstGoal)
        autoline:Toggle(label, desc, function(on)
            if on then
                notify(label, "Enabled.", 3)
                local map   = Workspace:WaitForChild("map", 8)
                if not map then return end
                local agoal = map:FindFirstChild("Agoal"); local bgoal = map:FindFirstChild("Bgoal")
                if not agoal or not bgoal then return end
                local first, second = agoal.Position, bgoal.Position
                if firstGoal == "b" then first, second = second, first end
                local half = #data / 2
                for i, e in ipairs(data) do
                    local bp = (i <= half) and first or second
                    local col = colors[(i-1) % #colors + 1]
                    pad(bp + Vector3.new(e[1],e[2],e[3]), col)
                    target(bp + Vector3.new(e[4],e[5],e[6]), col)
                end
            else notify(label, "Disabled.", 3); clearLineups() end
        end)
    end
    lineupToggle("Sae Line Ups","Sae's Drive Shot Line Ups.",
        {RED,GREEN,YELLOW,BLUE,MAGENTA,PINK},{
        {-58,-9,-127,71,35,-13},{-38,-9,-171,70,18,-13},{-16,-9,-176,45,45,-14},
        {15,-9,-174,25,25,-14},{48,-9,-161,20,32,-14},{71,-9,-134,22,5,-12},
        {86,-9,-113,31,19,-14},{99,-9,-137,29,34,-14},{-47,-9,-145,53,28,-14},
        {132,-9,-111,30,8,-13},{58,-9,127,-71,35,13},{38,-9,171,-70,18,13},
        {16,-9,176,-45,45,14},{-15,-9,174,-25,25,14},{-48,-9,161,-20,32,14},
        {-71,-9,134,-22,5,12},{-86,-9,113,-31,19,14},{-99,-9,137,-29,34,14},
        {47,-9,145,-53,28,14},{-132,-9,111,-30,8,13},
    },"a")
    lineupToggle("Kaiser Line Ups","Kaiser's Impact Magnus Line Ups.",
        {RED,GREEN,YELLOW,BLUE,MAGENTA,PINK},{
        {-76,-9,140,108,19,14},{-35,-9,178,80,-5,14},{17,-9,170,26,18,14},
        {81,-9,178,35,34,14},{54,-9,165,34,2,14},{-55,-9,171,87,-1,14},
        {-13,-9,161,76,15,14},{-42,-9,122,73,5,14},{61,-9,114,35,16,14},
        {130,-9,110,50,25,14},{110,-9,151,34,25,14},{39,-9,194,32,28,14},
        {76,-9,-140,-108,19,-14},{35,-9,-178,-80,-5,-14},{-17,-9,-170,-26,18,-14},
        {-81,-9,-178,-35,34,-14},{-54,-9,-165,-34,2,-14},{55,-9,-171,-87,-1,-14},
        {13,-9,-161,-76,15,-14},{42,-9,-122,-73,5,-14},{-61,-9,-114,-35,16,-14},
        {-130,-9,-110,-50,25,-14},{-110,-9,-151,-34,25,-14},{-39,-9,-194,-32,28,-14},
    },"b")
    lineupToggle("Yukimiya Line Ups","Yukimiya's Gyro Shot Line Ups.",
        {RED,YELLOW,BLUE,GREEN},{
        {3,-9,-216,68,144,-16},{62,-9,-193,50,91,-16},{-39,-9,-128,6,0,-12},
        {-32,-9,-134,15,8,-15},{-142,-9,-97,81,65,-16},{-69,-9,-212,158,223,-16},
        {32,-9,-130,-10,24,-14},{-115,-9,-160,33,72,-14},{-92,-9,-188,99,133,-13},
        {-40,-9,-208,50,116,-14},{57,-9,-122,-8,23,-15},{-3,-9,216,-68,144,16},
        {-62,-9,193,-50,91,16},{39,-9,128,-6,0,12},{32,-9,134,-15,8,15},
        {142,-9,97,-81,65,16},{69,-9,212,-158,223,16},{-32,-9,130,10,24,14},
        {115,-9,160,-33,72,14},{92,-9,188,-99,133,13},{40,-9,208,-50,116,14},
        {-57,-9,122,8,23,15},
    },"a")
    lineupToggle("Karasu Line Ups","Karasu's Dive Bomb Line Ups.",
        {RED,ORANGE,YELLOW,GREEN,BLUE,PURPLE,MAGENTA,LIME,BROWN,WHITE,BLACK},{
        {66,-9,135,-44,39,14},{24,-9,159,-70,19,13},{43,-9,147,-72,34,13},
        {-12,-9,160,-23,25,14},{-46,-9,184,5,110,14},{-76,-9,160,-6,74,14},
        {-28,-9,178,-11,65,14},{-96,-9,134,-25,45,14},{-47,-9,142,-19,18,14},
        {47,-9,124,-67,20,13},{-66,-9,-135,44,39,-14},{-24,-9,-159,70,19,-13},
        {-43,-9,-147,72,34,-13},{12,-9,-160,23,25,-14},{46,-9,-184,-5,110,-14},
        {76,-9,-160,6,74,-14},{28,-9,-178,11,65,-14},{96,-9,-134,25,45,-14},
        {47,-9,-142,19,18,-14},{-47,-9,-124,67,20,-13},
    },"b")
    lineupToggle("Rin Line Ups","Rin's Curve Shot Line Ups.",
        {RED,GREEN,YELLOW,BLUE},{
        {62,-9,121,-29,-9,38},{35,-9,150,-26,-9,50},{0,-9,161,-33,39,14},
        {-28,-9,154,-16,28,14},{-56,-9,135,-28,10,14},{21,-9,161,-40,-6,13},
        {-107,-9,113,-89,-9,90},{-133,-9,102,-27,0,15},{-78,-9,128,-27,9,17},
        {50,-9,135,-44,-3,13},{-62,-9,-121,29,-9,-38},{-35,-9,-150,26,-9,-50},
        {0,-9,-161,33,39,-14},{28,-9,-154,16,28,-14},{56,-9,-135,28,10,-14},
        {-21,-9,-161,40,-6,-13},{107,-9,-113,89,-9,-90},{133,-9,-102,27,0,-15},
        {78,-9,-128,27,9,-17},{-50,-9,-135,44,-3,-13},
    },"b")
    lineupToggle("Rin Flow Line Ups","Rin's Kill Shot Line Ups.",
        {LAVENDER,RED},{
        {-134,-9,266,-73,-9,74},{51,-9,237,-87,34,13},{-189,-9,192,-65,24,13},
        {111,-9,187,-116,16,13},{134,-9,-266,73,-9,-74},{-51,-9,-237,87,34,-13},
        {189,-9,-192,65,24,-13},{-111,-9,-187,116,16,-13},
    },"b")
    local linecreator = Tabs.team:Folder("Line Up Creator", "Silent/Line Up Creator Features.")
    linecreator:Label("Line Up Creator: Create Your Own Lineups!")
    local creatorColors = {RED,ORANGE,YELLOW,GREEN,BLUE,PURPLE,MAGENTA,LIME,BROWN,WHITE,BLACK}
    linecreator:Button("Copy Lineup Code", "Logs a lineup at current position & target.", function()
        local char = player.Character; if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local root = char.HumanoidRootPart
        local cam  = Workspace.CurrentCamera
        local vp   = cam.ViewportSize
        local ray  = cam:ViewportPointToRay(vp.X/2, vp.Y/2)
        local params = RaycastParams.new()
        params.FilterDescendantsInstances = {char, Workspace.map.gkbarriar.Abarriar, Workspace.map.gkbarriar.Bbarriar}
        params.FilterType = Enum.RaycastFilterType.Exclude
        local result = Workspace:Raycast(ray.Origin, ray.Direction * 5000, params)
        if not result then return end
        local hitPos = result.Position
        local map  = Workspace:FindFirstChild("map"); if not map then return end
        local aGoal= map:FindFirstChild("Agoal"); local bGoal = map:FindFirstChild("Bgoal")
        if not aGoal or not bGoal then return end
        local aPos = aGoal.Position; local bPos = bGoal.Position
        local useA = (root.Position - aPos).Magnitude <= (root.Position - bPos).Magnitude
        local goalPos = useA and aPos or bPos
        local tOff = hitPos - goalPos; local pOff = root.Position - goalPos
        local function r(n) return math.round(n) end
        local code = string.format("t(%d,%d,%d)p(%d,%d,%d)%s",
            r(tOff.X),r(tOff.Y),r(tOff.Z), r(pOff.X),r(pOff.Y),r(pOff.Z), useA and "a" or "b")
        setclipboard(code)
        notify("Custom Lineup Copied!", code, 5)
    end)
    linecreator:Textbox("Enter Lineup Code(s)", "Comma-separated codes. Empty to disable.", function(text)
        local char = player.Character; local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local map   = Workspace:FindFirstChild("map"); if not map then return end
        local agoal = map:FindFirstChild("Agoal"); local bgoal = map:FindFirstChild("Bgoal")
        if not agoal or not bgoal then return end
        clearLineups()
        local colorIndex = 1
        for tx,ty,tz,px,py,pz,gl in text:gmatch(
            "t%((%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+)%)p%((%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+)%)([ab])") do
            local pOff = Vector3.new(tonumber(px) or 0, (tonumber(py) or 0)-3, tonumber(pz) or 0)
            local tOff = Vector3.new(tonumber(tx) or 0, tonumber(ty) or 0, tonumber(tz) or 0)
            local gPos = gl == "a" and agoal.Position or bgoal.Position
            local col  = creatorColors[((colorIndex-1) % #creatorColors) + 1]
            pad(gPos + pOff, col); target(gPos + tOff, col); colorIndex += 1
        end
        notify("Lineups Loaded", string.format("%d lineup(s) created.", colorIndex-1), 5)
    end)
end
do
    local autopos = Tabs.team:Folder("Auto Position", "Silent/Auto Position Features.")
    autopos:Label("Auto Position: Automatically sets certain positions.")
    local aps = { CF=false, GK=false, CFConn=nil, GKConn=nil }
    local function firePacketsIfNear()
        local root = getRoot(); if not root then return end
        if (root.Position - Vector3.new(-371,13,-1599)).Magnitude <= 15
            or (root.Position - Vector3.new(-196,13,-1599)).Magnitude <= 15 then
            selectRole(1, "A")
            selectRole(1, "B")
        end
    end
    local function fireGKPackets()
        selectRole(5, "A")
        selectRole(5, "B")
    end
    local function autoPickToggle(label, desc, key, connKey, fireFn)
        autopos:Toggle(label, desc, function(v)
            aps[key] = v
            notify(label, aps[key] and "Enabled." or "Disabled.", 1)
            if aps[key] then
                aps[connKey] = player.CharacterAdded:Connect(function()
                    task.wait(0.3); fireFn()
                end)
                task.spawn(function()
                    repeat task.wait() until player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                    fireFn()
                end)
            else
                if aps[connKey] then aps[connKey]:Disconnect(); aps[connKey] = nil end
            end
        end)
    end
    autoPickToggle("Auto Pick CF", "Automatically picks center field on respawn / enable.", "CF","CFConn", firePacketsIfNear)
    autoPickToggle("Auto Pick GK", "Automatically picks goalkeeper on respawn / enable.",   "GK","GKConn", fireGKPackets)
end
do
    local autogk = Tabs.team:Folder("Auto Goalkeeper", "Silent/Auto Goalkeeper Features.")
    autogk:Label("Auto Goalkeeper: Automatically plays as GK.")
    autogk:Button("Auto GK V2", "V Toggles Auto GK, Y Toggles Metavision, LeftAlt Toggles Corner Gui & F4 To Disable.", function()
        if Shared.nexaraGKUnload then Shared.nexaraGKUnload() end
        local CFG = {
            TackleDistance = 16, MaxDist = 80, MaxJump = 22,
            SegmentCount = 150, TimeStep = 0.02, LineWidth = 0.25,
            JumpHeightTrigger = 7,
        }
        local KEYS = {
            metav = Enum.KeyCode.Y, autogk = Enum.KeyCode.V,
            corner = Enum.KeyCode.LeftAlt, unload = Enum.KeyCode.F4,
        }
        local Gravity = Vector3.new(0, -Workspace.Gravity, 0)
        local s = { metav = true, autogk = false, justReleased = false }
        local holderConn, inputConn, hbConn
        local ballHolder = ReplicatedStorage.workspace.ballHolder
        local lastHolder = ballHolder.Value
        holderConn = ballHolder.Changed:Connect(function()
            local newHolder = ballHolder.Value
            s.justReleased = (lastHolder == player.Character and newHolder == nil)
            lastHolder = newHolder
        end)
        local gui = Instance.new("ScreenGui")
        gui.Name = "NexaraAutoGK"; gui.IgnoreGuiInset = true; gui.ResetOnSpawn = false
        gui.Parent = player.PlayerGui
        local indicator = Instance.new("Frame", gui)
        indicator.Size = UDim2.new(0.012, 0, 0.025, 0)
        indicator.Position = UDim2.new(0.988, 0, 0.975, 0)
        indicator.BackgroundColor3 = Color3.new(1, 0, 0)
        local segments, segmentFrames = {}, table.create(CFG.SegmentCount, CFrame.identity)
        local segmentLengths, segmentShown, segmentDash = table.create(CFG.SegmentCount, 1), {}, {}
        local anyShown = false
        for i = 1, CFG.SegmentCount do
            local p = Instance.new("Part")
            p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false
            p.CastShadow = false
            p.Material = Enum.Material.Neon; p.Color = Color3.new(1, 1, 1)
            p.Transparency = 1; p.Size = Vector3.new(CFG.LineWidth, CFG.LineWidth, 1)
            p.Parent = Workspace
            segments[i] = p
        end
        local function hideSegment(i)
            if not segmentShown[i] then return end
            segmentShown[i] = false
            segments[i].Transparency = 1
        end
        local function hideSegments()
            if not anyShown then return end
            anyShown = false
            for i = 1, #segments do hideSegment(i) end
        end
        local paintSegment = LPH_NO_VIRTUALIZE(function(i, from, to, length, isDash)
            local part = segments[i]
            if segmentDash[i] ~= isDash then
                segmentDash[i] = isDash
                part.Color = isDash and Color3.new(0, 0, 1) or Color3.new(1, 1, 1)
            end
            if math.abs(segmentLengths[i] - length) > 0.01 then
                segmentLengths[i] = length
                part.Size = Vector3.new(CFG.LineWidth, CFG.LineWidth, length)
            end
            segmentFrames[i] = CFrame.lookAt(from, to) * CFrame.new(0, 0, -length / 2)
            if not segmentShown[i] then
                segmentShown[i], anyShown = true, true
                part.Transparency = 0
            end
        end)
        local function unload()
            if hbConn then hbConn:Disconnect(); hbConn = nil end
            if holderConn then holderConn:Disconnect(); holderConn = nil end
            if inputConn then inputConn:Disconnect(); inputConn = nil end
            for _, part in ipairs(segments) do part:Destroy() end
            table.clear(segments)
            if gui then gui:Destroy(); gui = nil end
            Shared.nexaraGKUnload = nil
        end
        Shared.nexaraGKUnload = unload
        inputConn = UserInputService.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == KEYS.unload then
                unload()
            elseif input.KeyCode == KEYS.metav then
                s.metav = not s.metav
            elseif input.KeyCode == KEYS.autogk then
                s.autogk = not s.autogk
                indicator.BackgroundColor3 = s.autogk and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
            elseif input.KeyCode == KEYS.corner then
                indicator.Visible = not indicator.Visible
            end
        end)
        local function faceTowards(hrp, point)
            local target = hrp.Position + (point - hrp.Position).Unit
            hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(target.X, hrp.Position.Y, target.Z))
        end
        local terrain = Workspace.Terrain
        local ballCache, ballSearchAt = nil, 0
        local function findBall()
            local ball = terrain:FindFirstChild("Ball")
            if ball then ballCache = ball; return ball end
            if ballCache and ballCache.Parent then return ballCache end
            local now = os.clock()
            if now - ballSearchAt >= 0.5 then
                ballSearchAt = now
                ballCache = Workspace:FindFirstChild("Ball", true)
            end
            return ballCache
        end
        local function ballVelocity(ball)
            if ball.Parent == terrain then
                local cf = ReplicatedStorage:FindFirstChild("CFBall")
                local vv = cf and cf:FindFirstChild("velocity")
                local sv = cf and cf:FindFirstChild("speed")
                if vv and sv then return vv.Value * sv.Value end
            end
            return ball.AssemblyLinearVelocity
        end
        local function tackleAt(hrp, humanoid, point)
            if point.Y >= hrp.Position.Y + CFG.JumpHeightTrigger
                and humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
            faceTowards(hrp, point)
            fireBase({{"tackle"}})
        end
        local function canReach(hrpPos, point, t)
            local dist = (point - hrpPos).Magnitude
            return dist > 0 and dist - math.min(155 * t, dist) <= CFG.TackleDistance
        end
        local tracePath = LPH_NO_VIRTUALIZE(function(startPos, velocity, hrpPos, show, canDash)
            local prevPoint = startPos
            for i = 1, CFG.SegmentCount do
                local t = i * CFG.TimeStep
                local point = startPos + velocity * t + Gravity * (0.5 * t * t)
                local segLen = (point - prevPoint).Magnitude
                if segLen > 0 then
                    local dash = canDash and canReach(hrpPos, point, t)
                    if show then paintSegment(i, prevPoint, point, segLen, dash) end
                    if dash and point.Y <= CFG.MaxJump then return point end
                elseif show then
                    hideSegment(i)
                end
                prevPoint = point
            end
            return nil
        end)
        local function trackedBall()
            local character, humanoid, hrp = refreshChar()
            if not hrp or not humanoid then return nil end
            local ball = findBall()
            if not ball or ballHolder.Value == character or ball:IsDescendantOf(character) then return nil end
            if (ball.Position - hrp.Position).Magnitude >= CFG.MaxDist then return nil end
            return ball, hrp, humanoid
        end
        hbConn = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
            local show, auto = s.metav, s.autogk
            if not show then hideSegments() end
            if not show and not auto then return end
            local ball, hrp, humanoid = trackedBall()
            local velocity = ball and ballVelocity(ball)
            if not velocity or velocity.Magnitude == 0 then hideSegments(); return end
            local intercept = tracePath(ball.Position, velocity, hrp.Position, show, auto and not s.justReleased)
            if show then
                Workspace:BulkMoveTo(segments, segmentFrames, Enum.BulkMoveMode.FireCFrameChanged)
            end
            if intercept then tackleAt(hrp, humanoid, intercept) end
        end))
    end)
    autogk:Button("Auto GK V1", "Reset or Click F4 To Disable.", function()
        local s: { [string]: any } = {
            plr = player, char = nil, cam = Workspace.CurrentCamera,
            hum = nil, hrp = nil, originalCamType = nil, originalCamCFrame = nil,
            guii = nil, cambu = nil, gerg = nil, dot = nil, kind = "",
            align = nil, onn = true, pause = false,
            ballHolder = nil, lastHolder = nil, remote = ByteNetReliable,
            con = nil, kill = nil,
        }
        s.char = s.plr.Character or s.plr.CharacterAdded:Wait()
        s.hum  = s.char:WaitForChild("Humanoid"); s.hrp = s.char:WaitForChild("HumanoidRootPart")
        s.originalCamType   = s.cam.CameraType; s.originalCamCFrame = s.cam.CFrame
        s.guii = Instance.new("ScreenGui"); s.guii.Parent = s.plr.PlayerGui
        s.cambu = Instance.new("TextButton"); s.cambu.Text = "Camera Mode"
        s.cambu.Size = UDim2.new(0.159,0,0.109,0); s.cambu.Position = UDim2.new(0.317,0,0.444,0)
        s.cambu.TextScaled = true; s.cambu.Parent = s.guii
        s.gerg = Instance.new("TextButton"); s.gerg.Text = "Body Mode"
        s.gerg.Size = UDim2.new(0.159,0,0.109,0); s.gerg.Position = UDim2.new(0.524,0,0.444,0)
        s.gerg.TextScaled = true; s.gerg.Parent = s.guii
        s.dot = Instance.new("Frame"); s.dot.Size = UDim2.new(0.012,0,0.025,0)
        s.dot.Position = UDim2.new(0.988,0,0.975,0); s.dot.BackgroundColor3 = Color3.fromRGB(0,255,0)
        s.dot.BorderSizePixel = 0; s.dot.Parent = s.guii
        s.cambu.MouseButton1Up:Connect(function() s.kind = "cam" end)
        s.gerg.MouseButton1Up:Connect(function() s.kind = "body" end)
        repeat task.wait() until s.kind ~= ""
        s.cambu:Destroy(); s.gerg:Destroy()
        if s.kind == "body" then
            s.hum.AutoRotate = false
            s.align = Instance.new("AlignOrientation")
            s.align.Mode = Enum.OrientationAlignmentMode.OneAttachment
            s.align.Attachment0 = s.hrp:WaitForChild("RootAttachment")
            s.align.Responsiveness = 300; s.align.MaxTorque = math.huge
            s.align.Enabled = false; s.align.Parent = s.hrp
        end
        s.ballHolder  = ReplicatedStorage.workspace.ballHolder
        s.lastHolder  = s.ballHolder.Value
        s.holderConn = s.ballHolder.Changed:Connect(function()
            local cur = s.ballHolder.Value
            if s.lastHolder == s.char and cur == nil then
                s.pause = true; task.delay(0.7, function() s.pause = false end)
            end
            s.lastHolder = cur
        end)
        local function cleanup()
            s.onn = false
            if s.holderConn then s.holderConn:Disconnect(); s.holderConn = nil end
            if s.align then s.align:Destroy() end
            s.cam.CameraType = s.originalCamType; s.cam.CFrame = s.originalCamCFrame
            if s.guii then s.guii:Destroy() end
        end
        s.con = RunService.RenderStepped:Connect(function()
            if not s.onn then s.con:Disconnect(); return end
            local ball = Workspace.Terrain:FindFirstChild("Ball")
            if not ball or s.plr.Team == lobbyTeam or s.pause then
                if s.align then s.align.Enabled = false end; return
            end
            if s.kind == "cam" then
                s.cam.CameraType = Enum.CameraType.Scriptable
                s.cam.CFrame = CFrame.lookAt(s.cam.CFrame.Position, ball.Position)
            elseif s.kind == "body" then
                s.align.Enabled = true
                local dir = Vector3.new((ball.Position - s.hrp.Position).X, 0, (ball.Position - s.hrp.Position).Z)
                if dir.Magnitude > 0.01 then s.align.CFrame = CFrame.lookAt(Vector3.zero, dir) end
            end
            local dist = (s.hrp.Position - ball.Position).Magnitude
            if dist <= 60 then
                s.hum.Jump = ball.Position.Y >= s.hrp.Position.Y + 6
                if os.clock() - (s.lastTackle or 0) >= 0.1 then
                    s.lastTackle = os.clock()
                    s.remote:FireServer(BufBase, {{"tackle"}})
                end
            end
        end)
        s.kill = UserInputService.InputBegan:Connect(function(input, gp)
            if gp or input.KeyCode ~= Enum.KeyCode.F4 then return end
            cleanup(); s.kill:Disconnect(); s.con:Disconnect()
        end)
        repeat task.wait(0.1) until not s.onn or s.hum.Health <= 0 or s.plr.Team == lobbyTeam
        if s.onn then cleanup() end
        s.kill:Disconnect(); s.con:Disconnect()
    end)
end
do
    local airdr = Tabs.assist:Folder("Air Dribble", "Silent/Air Dribble Features.")
    local bindKey = Enum.KeyCode.LeftAlt
    local ads = { enabled = false, isHolding = false, lastKick = 0 }
    local cooldown = 0.255
    local holdingConn = nil
    local function notiy(text) notify("Air Dribble", text, 2) end
    local function performAirDribble()
        local now = tick()
        if now - ads.lastKick < cooldown then return end
        local char = player.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not (hum and root) then return end
        ads.lastKick = now
        local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://76587445975710"
        hum:LoadAnimation(anim):Play()
        local dir = root.CFrame.LookVector
        fireBase({{"kick", 28, false, Vector3.new(dir.X*0.75, 0.65, dir.Z*0.75)}})
    end
    airdr:Toggle("Air Dribble", "Kicks ball forward and up.", function(v)
        ads.enabled = v; notiy(ads.enabled and "Enabled." or "Disabled.")
    end)
    airdr:Textbox("Air Dribble Bind", "Enter Key (Example: E, Q, LeftAlt.)", function(text)
        local formatted = tostring(text):gsub("%s+","")
        local ok, key = pcall(function() return Enum.KeyCode[formatted] end)
        if ok and key then bindKey = key; notiy("Bind Set To: " .. key.Name)
        else bindKey = Enum.KeyCode.LeftAlt; notiy("Invalid Key. Bind Is Now LeftAlt.") end
    end)
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or input.KeyCode ~= bindKey or not ads.enabled then return end
        ads.isHolding = true; performAirDribble()
        if holdingConn then holdingConn:Disconnect() end
        holdingConn = RunService.Heartbeat:Connect(function()
            if ads.isHolding and ads.enabled then performAirDribble()
            else holdingConn:Disconnect(); holdingConn = nil end
        end)
    end))
    trackConn(UserInputService.InputEnded:Connect(function(input)
        if input.KeyCode ~= bindKey then return end
        ads.isHolding = false
        if holdingConn then holdingConn:Disconnect(); holdingConn = nil end
    end))
end
do -- Shooting Assistance (Nexara): Shot Predictor rings for all 5 base curve styles.
    -- Runs as its own chunk with its own environment: the original code keeps its state in ~260
    -- globals, which would otherwise overwrite this hub's locals (player, hum, ...).
    local shotfeats = Tabs.assist:Folder("Shooting Assist", "Silent/Shooting Assistance Based Features.")
    local shotBuffers = setmetatable({}, { __index = function(_, k) return k end })
    local okShot, shotErr = pcall(loadAzlModuleIsolated, "shot_assist", shotfeats, ByteNetReliable, shotBuffers, notify)
    if not okShot then warn("[Nexara] Shot Assist error: " .. tostring(shotErr)) end
end
do
    local othsil = Tabs.assist:Folder("Other Silent", "Silent/Other Features.")
    local g = (getgenv and getgenv()) or _G
    do -- Shot Trajectory (base curve shot preview)
        for _, name in ipairs({"clear_trajectory_lines", "ClearTrajectoryLines"}) do
            if g[name] then pcall(g[name]) end
        end
        for _, child in ipairs(Workspace:GetChildren()) do
            if child.Name == "DecodedTrajectories" then child:Destroy() end
        end
        local ST = {
            mode = "follow", lineThickness = 0.2, defaultLength = 60, currentLength = 60, pitchOffset = 3,
            lengthByStyle = { sae = 135, kaiser = 160, yukimiya = 185, rin = 160, karasu = 125 },
            colors = { Color3.fromRGB(255,170,0), Color3.fromRGB(0,200,255), Color3.fromRGB(255,80,200) },
        }
        local shotsByStyle = {
            sae = [=[
TRJ1|-8000|-54383,301,127243|-1736,-7|44|7qsD2ak83H59BqG_chrCuGvhBhxCmF9hBnoCmDtcr7BsB1VxlCArX5hC5B5Tj9BrDnQztB1DxK1yBvF9J1uBvGpHltB1HnFrwB7JxDplBhCd7oB2DcpiB8CyC7hB6BiEphBK-F7elBuHnbjCgI_ejEqLxb9CkMrakB6MhXWsL5UJoKnbpCwN3SCoJ_RA8IxUVkK7SCqJlRHwIvPB2HtPAyHpOAiHlOAiHtNA0G_IAuEtMAkG_LA-FxKAmFhKAgFvJA2EAAA,
TRJ1|8000|-41412,301,120644|-1736,-60|44|5v5C2qG08mHzuB-b1X5wB6b9W9wByapV_vBwY9SzqBuUhPpoBiS1MntBsS3LlpBkPzInkB4LzF5f-InD_gB8HvBlgBmGQndkEqCjd0CoExbegGnaV4HxV3B6H5WpDmKhX5E-L9WxGsMzRnGyJzShIgKrQrI8IjRlKoJ_P7K2IxNxKqH9O_MkIlO7N0HzM3N6GpLxNkG7L1PuGrLvQkGtKxQ2FpKhSyFxJ_RmF9JtUsFlH9P8DtIjUyEhI_UsEvH9UiE1H_WkEpGzUuDjD1K2B,
TRJ1|5263|-42489,301,120830|-6064,-258|42|540Cy2BkorHp9BylBzlBpzBuelep4BigBxf16BkgBjf18B0fjet2B2a7Y79BkctZ32BoXrU16BgWjS9mBqNrKnwBmO9J3oBwKtGpqB4I9D7oB-FRpa6CevbyB4C1cIyE3bnBsGpZvC0H3e_E2L1WpF4KlZvH2M9TzHmKtT1I8JrTjK8JtT7L8JnShNsJzQrNuIvP_N-HhOlOkHhP_Q4H1M5PuGnNlS4G7L_RiGrL3S6FxK_SsF9M1Z0GhIxRiE9G_PyDzIrVsElDtI2B
]=],
            kaiser = [=[TRJ1|-8000|-54309,301,123885|-1493,-887|44|jusDub8txH7-C-I1Il4CiH9Jz-CmGxMh1CmEnNp1C2CzP5pCY1P9lCX9Q3mCvC3Tt9B5DvT7tBhEnQvzBhGvU_vBjHjVrwBhJjYtnBlJnWllB7HpXvjBmD7YnhBiFlanfsD_b3ayB7a1UAvX_SLnW5EB1FdBfDAFn2BrJ3zC7VPvhB5PI9XhNZ3TpM9BxS1MTnTpMBxS_LVjS3JD5O9IFtNhKDnPzIA_MxIA_MzHAxL3IAlNtHAnLjGAnJhGAjJhCAlD,TRJ1|8000|-54309,301,123885|-1125,-1323|44|57rD-8BmgxH9kBkX3M_tCwwB7czxCoyBrgBtrC8tBngB_8B2kBjcl5B-hBzc53BygBjejvBibzblyBoc_fvjBwT9Ylb2OpUztB0XjmB3Z-MzXxc4NjdrXwK9arWqJld1R6G7ZzR6F7d9MuD9ZvMoC7dzJQxcpHhBpchFnC7ZxFvEpflE1E5X7DzF5V_DvH9WtDpHpT1DxJhVlDpJ3R1DzM7UtDtNxTlD1OpS5ChO3PrClNrNxC3PzOvCjRlOlClQpM9B1P_K_B7RvL9BnS5K3B_R9Jb1J9E,
TRJ1|2170|-52677,301,125277|4276,8249|44|1mlD4qBgp2H-9ByWwsB6kCmYm0BykCwX81B4kC4W24Bm_B-Ti3BqyBiPsuBi1B8Og0B4uBgMkxBkoBsJktBimB4HwuBygByFirB8f-D8uBmUwB4gB0XMwqBkXxB6vBoN1C8gB2L5DwhB8I3EqfuHnGkhBsFtHghBmDpI6fuBpMgpBI9IuZI3KsbIpMsbGjNoaI9O0aI1TkfE3L0QG9P4UG_PkTExQmSExP6PGrL4UEuG4PEsIuPEkH2OEwFmOEwDgMCkCqMEQqMEdmLAAA,
TRJ1|894|-53540,301,127267|-2913,-9439|43|5irDokBws1HzzBkJj4B5jCoKxuC75B2H3lC52BiGrlCh0BiEnmCvrBiCl-B5jBK92B5fd9zBve5C92Bja9D9yBhWlF7vB9U_GhzBlR1IzxBxNtJ_tBxI3IlkBjHzKjnB5E7I7nBvCkC1jBJ0E3iB6B-DxiBsDoC5e0EgBnfgFV_gBsEjCxcuF3EpjBiErFra8D5CrZoDoB7UkDuBvUiDG1TsDpB_V2ClCvRyCRzQqCGrPyCZxQoCN1OoCGxO8BFjM-BD1M-BB1M4BAtLqBAnI,
TRJ1|2550|-53596,301,125279|5031,-7494|44|ljoD6tB6uyHoH2Uh9BoP6jBntD8Ngbz1CgO2WprCgR2WjvCoSoU3qC4RiQ7_BoTqOt9B4T6L53BuU0JxzByS-GjqB8VkG1sBsXwE5qBgUsC3gB0dmB9qBgYV1eoYjCtbqb1Dzb2crFrZ6Y3FnT0Z9GtRmd7IpR4b5JtP-X7JnN2YzLxN2WhMvMyUtMpLqWhPpM2T7O5K6S1PrKkR3PtJgRlRrJ2NhPvHoPnStIoP7TrImN1SnHgN5RlHmM0C1G4LqKvG0K6I5F6L-HvG8KmG_FAAA,
TRJ1|5072|-53596,301,125279|5660,-2837|44|tonD-6BgkzHgqB4oBn-BmsBipB9-B6qB4lBj6B6mB6gB3yBorBqiBt1BiuBmiBv1ByoBwc9sBqiBiWjjBolBqW5jBwoBqWnkBmmBmTvf2jB-P1awiB4NtXkhBwLlU2hBiKlSmjB0ItQqjB8G7N8eqE7J4lBmDhJwgBgBrFokBdjDudnCL-jB7E2BsZ7EqB0VrFmBsX7GoBuZlJsB2Y3KqB2StJgBuW_MoBiQxKa6S7NiBwQ1Nc8StRgBoQ5Qc4MrOW8OzSaoMxQUwNhUYyJvPQgM7UU2LjWWAAA]=],
            yukimiya = [=[TRJ1|-8000|-64006,301,109665|1701,-350|44|315DqiB-70GuyBsGhVw-BuGrXuiDwH5f8hC4CjRizCaxQukC3BhJm6BhD3E8wBzEHo7BpHkD49BlK8HmrBzIsIkvBnLyMgvBXoQoiCkGudqiB8BsS4iBQkVilBrBwZomB3DiequBlH0mB4fgB2akdyBwY8eAgakdvC0YsYLwUiWB0SwXT6TqULkRwbDmXuTAsQqOAiMiSAmP4RAgPuMAuKyMA0K8JAqI0PAmN2KAgJ-JAsIkIA8GuIAiHkKAyIkIA6GiBAe,
TRJ1|8000|-64006,301,109665|1653,-531|44|tt6DgzC220GyemXzSw0B0lB1cyiC6sBlgB87B0lB9YonC6nBrWg1BoblNg0BsXhIqsBgS9Dm3B2SOoyB0OiEwnB8IgH8lB-GgJunB8E8M62B-CwXwnBLyUsjBnCoVgb9CiSktBhI6iBuiBpI4bmerJwY0a_JyV-Z1LkVykBlU2d6TxMiQqZ1SyUiRpO8N-SzRsPuV3WuRoRhUgOuO5S4LiNxS0K8RrcwOgOpYsL-L5W2JmLlXkJuKpXuIkNxgB0K6IjLmH4IoKkH2HuLoGuI-K6GsJiK2H8E-E-D,
TRJ1|2518|-64006,301,109665|8448,-3245|42|lk6Dg7But0G-6BiY9kBizByT7d41BwS9bq9B4Tzdi5CoX5hBogCgO1Ti9BoK1NswBwG_H-pCwF7E40BwBU8uBZmE2vBlDmI89BlH4PgvB3H8P0uBhK4TiiB_ImRyqBhNyYmsB1PybghBxN8UqnB5S-Y0gB9R4U-gB7U8Uid3UuSkYnTqP4XjOiPgaqJyQ0b6LwRiTiGkMgS8DuL8RqBqL4TfyMqQ5DsK0NlF0IiNnHqI0Q_MyKgLnEgHiLkEgH2JoDkGkKYuGsJpB-F0DpBqC,
TRJ1|3271|-64006,301,109665|7854,-3019|42|ln6DuiCyu0G8jB0SxXwhCmfzmB47B0angBo5C6iBnoBogCyVrXo-BkSjSi7BoOxMkmC2MhI81B6GvBi1BkE2C6pBuBiFimBNuHk3B1DwPgxBvFuRwlBlGyQymB_H0TmhC5RkoBsfrKkU2e9LgUyjBjQqX0hBjSgWuclR0Ssf5VyU8XzS0P-Z9WgRiX_WkPkZ5buQyShQkM4QqHgL0VsNmO4O2H2JyP4FkKsMwCmI-OG4JyL7ByH4JvDsG-I7E8FqJ5GiGsM7MkI0JxKqGgFqBoD,
TRJ1|5505|-64006,301,109665|5163,-2482|43|_x6DyuCuq0GogBkY7ZozC45Bn8BmnBsYpY0gB-SpSyrCooB_kB80B-YrVgvB0TnP6vBuR9LymC2UpKsuB4KzC6uBiIoB-wB0FyFmrBuCsIgvBE8MsmB7BqN6mB3DkQ-xB1HgZoxBnK-bgiBrJ4Tmd3JiRue5L8RskBpRqV-iBtTwUwanRwPoT9NqLwU3QgMkehc2R2TvUwLwTrWuLuU7agM0R1ZqK8OzX4IsNnX6HqMlXoHsLpK0GsQuQ0J2K4KoGwJgIyF4I2FkFkMwEkHgJeoF8CL2B,
TRJ1|2359|-64006,301,109665|8543,-3317|42|3j6Dm5B8s0Gu7B-WxlBwwByRzc49B-TngB4-BuS5d8_C8WrkB-xB4JnP20BmIxMg8B6GhKs7BgElFuoCcMmqBtByD2rBpD4Gs3B_GsNq0B5IuQgzB3LqVsnBvKgT2iB7KsTq1B7TghBgoB7QgZ-YpMyPuc1P6R-kBnXiXmdxUqSsYjQmP4T8CsM-UsIiN6d4K2SiQyEgKoUsD2MsPgB0JiSjBoLoXvFyO8OjGqJwOlIiJwPpJ2JgOK4I-K4C6G4KkB4G0KpB0G4KhE4GuHtC0E,
TRJ1|1006|-64006,301,109665|8938,-4131|43|vi6D4kB8k0G-wBkI9iB-1CsLz3B8nCqHpqB-3C0EjrBiiCcnb6zBjB5Ro0B3C3OwyBjErLkiCrIhJ2qB3GlDygCvMJmsBnKoDsqBrLiGq8B0BuNmuBiEuNs5B2DiVqdIkN0mBnBkTwvBhEuYwmBzF2T-mB1D8TmcsCuO6mBe6Tmf1B8P6YtD2MkY2BqMgbH6N8ZNmNmUJqKmSHqJqUDsKiTA2JqQAsIkMAmG0LA-FgQAkI4KAwFgMAkGqKAqFuJA6EyLA8F0DA8B,
TRJ1|5502|-64006,301,109665|5409,-1898|43|9r6DyuCuz0Gy4BomB1iBiqBmb7XonC0qBpjB-jCmkB7awkC0hB_W6yBgWxMsvBiSjI2sBiPzE44B4PZ4tBuK0CyvBiI-G2mB0E0I01BkD4Q-yBH4UwtBrDoXmgB_D8SmkBvGoY2rBrKggB2gBzJmYgiBxMsZkW5JwQ-pBtWofkYhPgSqUrOmPwVlRgQkX9UqRmY7YgS6S1ViO-QzV0MsPzVuL6S5diOsMlVmJwMrXsJ4L9X4IoO5B0K2M0MuJ8JoKsH-H4G-F4HoF4FyJ8DkHwIesG8FbsE]=],
            rin = [=[TRJ1|3134|-45834,301,99436|-7476,4130|43|577CqzB0yiG3rC0d4CrxCifiFjhD0jB4Jz0D0oByRtmCgYiMpHwCoBpBOIruCmVqc7lEkiB21B7gCuO0fryB2HiiBzgBmD4ajiByB8gBziBpB-oB_VxC4exRzD2cvR1FqiBvPtHykBlN_IsmBrOpN0uBhLtMokB3HnKuZzJvOufhMnVynBlHpOyXjItS2arIpVsbnG3RuU5GxVsWvGzWsVrFzUyRlF7ViRzFxXsSvEC2OjE0JwNhEkKqNlE0I6N1D2FkM1DwDiM_CiB8JlDVsKpBhBsE,TRJ1|-7988|-55163,301,104390|66,1755|43|xusD2jB4puGhWwK2yBvuB8V41DtfyOy5C3eiOqkDlW4J63CpOgG6oC9IsDm8B1G-B0qCnBP65BoCrCm4BuF9DwyBsGjEklBwNlIg4BmOpIipB0RjKkqByXnN0sBgX5M-jBgWlMigB8G5DgKoBX8Bk9BrN-9BgoB_B0oBkckE8csXqDgY-UqBwVoUP6U-SvCuTwSxEgT8ShHuT4N5GkOmOxByOyNgD-N2M8BiN-NDqOsNnC4NgJrDoJmMKwMkHSsHuIN0IsHtByHsIK0IwHL2H,TRJ1|8000|-54842,301,112978|114,1733|43|j7rDw_Bw2-GrhB-qB4gCtjBswByrC_vB8mC2zD1V2jBs9B7VopBirCxO-hBkiClJ2e2gC_D-V2xBe4W65B6C0MgjBgIgPqvB2MmMuuBmOmIsmBuRmF-iBiUkDkhBwVeydmZdyd0YxC2Y4alE6XodvGqZ0ZzHkWuX5ImUmYjL8U0T5K-Q4TvMgR2VhQ4SuQ7NmOgQrP4NoRxS8O8V_a8SwM1R4KoM5SyK4M3VgL-MvYmL6KpWqJyJxVoI8IxV0H4J_ZuIyJ3boIqF3Q0EiHxXiGmFvSuE,TRJ1|6857|-54842,301,112978|480,3622|44|v0rDm-Bs4-G7S-c0uB3lB0_BuqDrZmuB0vCpW4vBw2ClOukBilC3JiiBwkC5E4bm7BRiVowBoDiXi5BsDsQ2pBuL-N8sB-M2LqpBwRiKwqBuRsG4hBiVoE-gBkYkCmfuYA2akiBtC0fgd9DyWkhBrG-XscrHqU8cxJ2Uqa5K8S2WnLqQwVnMsPgUpNqO0S_NsN0RjP0MmRrQqMuM_M-IuU5X2O-MjRoJgP5V4K8L5SwI6NlY-JuL7VmIiLjX8HkKnXqHuK7ZwH8I5XqGuI1YiGuHtXsFAAA,TRJ1|5662|-54842,301,112978|826,5440|44|hzrDs8B-5-GpQoZwrB3b6rBksC5ZmxB07C5Q0iBiiCxR2qBi1CjNsqBs5C7DmckhCPwUgyBiD8SmyBqGuQ6vBkIiNypBwK8JykBuR8LsxBsGkEwRqBc2DIEUuyCkFyrD4hB9BkiByfpE8Z0dzFsV-fhIwW8c1JoU0bnLuT-WlLkQqY5NiR8VrOsPoX1RqQsPpN6KqRtQmMiTtUsN2Q_T4LwOnTkKuOjVmK0PrZgL2K_SuH0MvY8IsKjWqHuK9XqHkKtZkHiJtYsGmI9X4FgG_PoEAAA,TRJ1|5220|-54842,301,112978|1240,6002|43|xvrD87Bk8-GjOoZ6tB3aq0BgiD5T-rBi1C5S0yBumD_I-hByoC3DsZy5BPmc8jC0C-RuuBwF2R-wB2JkRi0BkL2M-qBmOsK4oB4SyImpBiY0GmqBiYmDgiBuba8fwbjBmbod_CwYmjBtFmZ2epG4T2gBzI2UwcvJgS-YjK6PyarM6QsbvPqRsfhV6TkT_OkMkQlOmKsQ5PsKiUzV0M6S1W-LqMtQ6H6OxVsJsOjXiJ4NpY2IwJ_RgG0MnagIiK9WsG4Kta6G6JhamG8IpN0F-DqDwC,TRJ1|2752|-54842,301,112978|1838,8676|44|turD8wB6h_GpNkS6wBlZslBupDlQibqwCnO0b82ClLwe6oDhEsS2kCSyQwmCoDsNy-BwG8IqyBkK6Hm1BiO4F00B6PiD4sB-UiB8uB-c7B0yBqU9CidygBrGqnB6WtFoXwdhImaiiBnKka8dlK-Uwc9K4TyhBvPoX2etQmVuXvOmQsVzO6O4U7PqO0fnb8V8SvSgNoQ3RqLuS3V2MmSzX0MoOvK6JkN8FiJyMgJ2I4O8JmK2N6GuJmL8D4HyJ0B0GsJGwG0J3B0G0IlD-FmI5E2F0BjBkB]=],
            karasu = [=[TRJ1|8000|-54942,301,119074|-1469,-926|44|r9sDktC8kmH1RmW1hB9f6kBz4Bhb8dtuBrhB8hBx1B9hBwf3yB5cyYroBjeoXnnBjnBobrvB7emSlhB5S-J5SxdyNjbhkB6NxdvX6GxQ7XyFjP3XkErNxX2CtL_ZoBzKtYFlIpRJzF5CBdZAHndnGxCr2B1MnEzd_JtB9U7IXvRjJTnRpKRxUrOT7RjOR9OrNPhQlQPjN1ON_MhQN1MjRLxJhOJrM9TNjKzRJ9J5SJ5H7PH1I_SJhHvQFlIxUH3BvEB,TRJ1|-8000|-54942,301,119074|-1618,-630|44|x9sDygBopnHliB6J3lBlvBqL_wBxvBuK_vB5wBuJrvBl3B6IhzBvtB4F7nBxuBmErmBvoBqCtf_mBgBzcpmBP_Z1mB3BtY1tBhEhaxjBxElSxlBrGjR_hBnHrN5kBrJnMnhB_J9I5hBzLhH1arK3D1cpMtC7Y3IV_a0Dahb-FmCrXqEgCtXkDgC5SsB0B5YEkCtUtB4BnT7C2BhSjEwBvRvFwBvP3FsB5PoBsBpOgCmBxOaoBzLNgBpNhCmB_LvCgBxLMgBtKCepJfYpKHexEDM,TRJ1|5090|-54942,301,119074|-5777,-2529|43|7rtDioCwrmH_cmYxlBnpBogB5yB1sBihB30B51B2kBz7BtlBqX7mBpxBwbjvBziB2Rhf1fqOlajqByQ1fzcyJvTndsIlSrnB6IvVjgBsFlPta0CpK7ZmBvI3aBhHzaxBpF_Z9CpD1ZrExBtYvFI9Y_G8BrVpHiC7V9ImCxVpKmC5StK8BhRzK2BtU1OiCjQ_M0BzS7Q8B1O_OuBnPhRyB7LxOmBtOvTuB1LjRmB7KzRiB1J3QgBvJ1RezJlTe9JxVgB1J1WgBpInIaAAA,TRJ1|4207|-54942,301,119074|-6887,-2769|42|1wtD4kCgsmH7boUthB_sBwepzBl5BokB_9B5eqS7f1xBobvwB_sBkW7oB3iBuPrd3wBiTjmBjd8J7UnfsJ5U1tB-K_a9bkFzOhnB6EvR5hBiCtM1iBErKrZlB_F1YxC_DrahE1ChiBpHZxXtGkBpXzHwChYtJ8CzWrK4CtS3JmC5T7LsCjT_MqC5RxNkChRzOiClQnP-BtRrSkC9L3NuBlQ1U-BzKzOqBpN9TyBpMnUwB3MhXyBtJlSkBtIxMgBxKmGoB1J4KmB_CmDM,TRJ1|2129|-54942,301,119074|-8883,-2813|43|n_sD0nBqsnHvlByPplB_kCiZ9_B1hBwLre1nCmWr9BrqByLniB3zBmMrnBh0BsKhlBlsBmHrd1uBuFncvjB-C7ThlByB5S9jBErQ3jBpBrO3yB3E1QzfrEvI3blF3FndxGxErgB_I5CrY9HTpctKc_YpKoCzarMgEnY1M8DpZ9OkEjSzLgD7SxNkDnSpO-CtS9NiD5WgD4D7OuGuC_RmH-CpQmF0CzPmDyC5OoBuCnNNmC3MhCiCtLtD8B9LpFgC_LtH-BnJ7GwBhHzFmBAAA,TRJ1|6545|-54942,301,119074|-3929,-1351|43|z2sD42BgunHhkBgftpBtqByiBtuB5lBsd3nB9sBmhBntBn1BukBhyB7uBud9oBvrBoZxjBzjBsStazjB4QtY7vByTrdpc4JlPhiBkKrQ5ZoG3KnjBsGjM_c6DlI_f8BpGrYAlDvWjBxBjiB9DMxTvD0BhalGgE3UjG-D5V_HoE3T1I8DpSrJyDzShL0DpLvHoCpW3QsE5OzM8CjNvMyCjP9P-CjMhOsCjMtPsChLnPkC5MrTwChKxQgC3KnTkC9HnPwBxKjWiCxIlT2BjJpW6BpElLa,TRJ1|5428|-54942,301,119074|-5521,-1898|43|x3sDi1B4tnHziBoc5nBxpBkfpsBx_ButBnhCr1BmjBpzBrjB2V_f9jByU3eroBuVvgBvlBkShcvrB6S7dxdkLpSlgB2KnSvhBuJ9QnhB2H3OnemFpL5dwDnJ7c8BhHtaI1EtanB9C3ZzCjBnZ_DUlYlFmCnZ7GgE3T1G2DzV1IgE3TlJ2DhRpJmD_QtKmD_U5O-D3S_OwDnS3QuDjRzRmDnNnPuC_N3R0ClKhO-B7L3RmCrLtSkC1K7SgC5K5UgCxJ9T6BvI_SyBzJvX6BvCnGQ,TRJ1|4960|-54942,301,119074|-6115,-2146|42|53sDg0BstnHjgB8YvkBjkB0atnBt0BukBv2BhrBwchrBnqBia9nBrqBmY3lBtnB6U_gBvmBwS_dnlBmQ_avkBiOlY1jB8LtVvkBuK7TnfmH7OvnBwG1PtiB-DvL3XmBjG3aApFjgB3BlEnWtCrBjY5DFvbhGgCjV5F8C5X9HkExVzI4DnV_J4DhYnNoErS5LmDtR1MiD7NnLuCpWlU-DpO1OwC9OjR0CrN7QqClR7XiD3M1TmC_K5S-BvIpPwB5LtXiCxJrU2B7KrZ-B1EhJa,TRJ1|4648|-54942,301,119074|-6511,-2241|42|r4sDkzB0tnH7lBicjqBvxBuiBp0B51BojBl2BxyB-enwBxnBsWxjB5mBsU7gB1lBmShe3qB6S7fhlBuOrZxiB4LvVztBmNzZzgBsH3P7euFjNnjBqEzM3a-B9HtdS5GvfrB7E1e9C5CjY7DL1ZvFsBjYtG6CtXzHgE9VxI8DvUtJ2D9UhL2DjTzLuD1S9MqD9QlNgD5P3N6CxP7O6ChMzMkCtQlT-CjO_RwCxLnQiCpNpUsC5NtXuCzKvT-BjLtW-BxJ1U2B3J5N4BxD0DU,TRJ1|4102|-54942,301,119074|-7163,-2369|42|h6sD6xButnH9jBuYvmB7zBqhBj1Bh0Bsf5yBlvBuaxrB7nB6U_iBrtBgW1lBnwBoVtlBvqBwQne7kB2MnY_lBqL5WzwB2L3Z9dyF7N5fuE9MprBwDtO5aWjHndX7F3mBtD7E3d7Ef_azFUxXpGoCvXxH4DjdvLqF3V_JgE3U_K4DlT5LyD_SnNuDxR1NoDpQhO-C5PjP-CrOnP0C5O9Q2CtRxWmDtM1RqCnK1P8BhMhUmCpLvUkCxJzS2BhLnGiCnI8HwB9I2J0BAAA
]=],
        }
        local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
        local alphaIdx = {}
        for i = 1, #alphabet do alphaIdx[alphabet:sub(i, i)] = i - 1 end
        local function decode(tok)
            local p = tok:split("|")
            if p[1] ~= "TRJ1" or not p[6] then return end
            local n, pp, lk = tonumber(p[5]), p[3]:split(","), p[4]:split(",")
            local lookX, lookZ, pitch = tonumber(lk[1]), tonumber(lk[2]), tonumber(p[2])
            if not (n and lookX and lookZ and pitch) then return end
            local pos = Vector3.new(tonumber(pp[1]), tonumber(pp[2]), tonumber(pp[3])) / 100
            local f = Vector3.new(lookX / 1e4, 0, lookZ / 1e4)
            f = f.Magnitude < 1e-3 and Vector3.new(0, 0, -1) or f.Unit
            local r = Vector3.new(-f.Z, 0, f.X)
            local values, v, m = {}, 0, 1
            for c in p[6]:gmatch(".") do
                local d = alphaIdx[c]
                if not d then return end
                v += (d % 32) * m
                if d >= 32 then m *= 32
                else values[#values + 1] = v % 2 == 1 and -(v + 1) / 2 or v / 2; v, m = 0, 1 end
            end
            if m ~= 1 or #values ~= n * 3 then return end
            local w, rel, x, y, z = {}, {}, 0, 0, 0
            for i = 1, n do
                x, y, z = x + values[i * 3 - 2], y + values[i * 3 - 1], z + values[i * 3]
                local pt = Vector3.new(x, y, z) / 100
                local d = pt - pos
                w[i], rel[i] = pt, Vector3.new(d:Dot(r), d.Y, d:Dot(f))
            end
            return { pitch = pitch / 100, world = w, rel = rel }
        end
        local folder = Instance.new("Folder")
        folder.Name = "DecodedTrajectories"
        local function makePart(color, ball)
            local p = Instance.new("Part")
            p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = true, false, false, false, false
            p.Material, p.Color = Enum.Material.Neon, color
            if ball then p.Shape, p.Size = Enum.PartType.Ball, Vector3.one * 0.8 end
            p.Parent = folder
            return p
        end
        local layout = LPH_NO_VIRTUALIZE(function(l, pts)
            local segments, cframes, lengths = l.segments, l.cframes, l.lengths
            local shown = #pts - 1
            for i = 1, shown do
                local a, b = pts[i], pts[i + 1]
                local d = (b - a).Magnitude
                cframes[i] = d > 0.01 and CFrame.lookAt(a:Lerp(b, 0.5), b) or CFrame.new(b)
                if math.abs(lengths[i] - d) > 0.005 then
                    lengths[i] = d
                    segments[i].Size = Vector3.new(ST.lineThickness, ST.lineThickness, math.max(d, 0.01))
                end
            end
            Workspace:BulkMoveTo(segments, cframes, Enum.BulkMoveMode.FireCFrameChanged)
            for i = l.shown + 1, shown do segments[i].Transparency = 0 end
            for i = shown + 1, l.shown do segments[i].Transparency = 1 end
            l.shown = shown
            l.startMarker.Position, l.endMarker.Position = pts[1], pts[#pts]
        end)
        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.RespectCanCollide = true
        local ignore = {}
        local function cast(a, b)
            for _ = 1, 5 do
                local hit = Workspace:Raycast(a, b - a, rayParams)
                if not hit or hit.Instance.Parent ~= Workspace.Terrain then return hit end
                table.insert(ignore, hit.Instance)
                rayParams.FilterDescendantsInstances = ignore
            end
            return nil
        end
        local anchors, live, enabled = {}, nil, false
        local function findStyle()
            for _, holder in ipairs({player, player.Character}) do
                for name, value in pairs(holder:GetAttributes()) do
                    if name:lower() == "style" then return value end
                end
                for _, child in ipairs(holder:GetChildren()) do
                    if child.Name:lower() == "style" and child:IsA("ValueBase") then return child.Value end
                end
            end
            return nil
        end
        local function sample(rel, u)
            local x = u * (#rel - 1) + 1
            local i = math.min(math.floor(x), #rel - 1)
            return rel[i]:Lerp(rel[i + 1], x - i)
        end
        local function newLine(color, count)
            local l = {
                segments = {}, cframes = table.create(count - 1, CFrame.identity),
                lengths = table.create(count - 1, -1), shown = 0,
                startMarker = makePart(Color3.fromRGB(0,255,0), true), endMarker = makePart(Color3.fromRGB(255,0,0), true),
            }
            for i = 1, count - 1 do
                local seg = makePart(color)
                seg.Transparency = 1
                l.segments[i] = seg
            end
            return l
        end
        local function rebuild()
            folder:ClearAllChildren()
            anchors, live = {}, nil
            local style = tostring(findStyle()):lower()
            ST.currentLength = ST.lengthByStyle[style] or ST.defaultLength
            local data = shotsByStyle[style]
            if not data then
                if not Shared.suppressNotifs then
                    task.delay(1, notify, "Shot Trajectory", "This style has no base curve shot (or isn't added yet).", 3)
                end
                return
            end
            data = data:gsub(",%s*TRJ1", "\nTRJ1")
            local count = 0
            for tok in data:gmatch("TRJ1|[%w%-_|,]+") do
                local shot = decode(tok)
                if shot then
                    shot.pitch = math.max(shot.pitch, ST.pitchOffset)
                    table.insert(anchors, shot)
                    count = math.max(count, #shot.world)
                end
            end
            if #anchors == 0 then return end
            table.sort(anchors, function(a, b) return a.pitch < b.pitch end)
            if ST.mode == "world" then
                for i, shot in ipairs(anchors) do
                    layout(newLine(ST.colors[(i - 1) % #ST.colors + 1], #shot.world), shot.world)
                end
            else
                for _, shot in anchors do
                    shot.pts = table.create(count)
                    for k = 1, count do shot.pts[k] = sample(shot.rel, (k - 1) / (count - 1)) end
                end
                live = newLine(ST.colors[1], count)
            end
        end
        local view = { look = Vector3.zero, origin = Vector3.zero, at = 0, ignoreAt = 0, char = nil, line = nil }
        local function refreshIgnore(now)
            local char = player.Character
            if view.char == char and now - view.ignoreAt < 1 then return end
            view.char, view.ignoreAt = char, now
            ignore = { folder, char }
            local map = Workspace:FindFirstChild("map")
            local barrier = map and map:FindFirstChild("gkbarriar")
            for _, name in { "Abarriar", "Bbarriar" } do
                local part = barrier and barrier:FindFirstChild(name)
                if part then table.insert(ignore, part) end
            end
            rayParams.FilterDescendantsInstances = ignore
        end
        local function viewUnchanged(look, origin, now)
            if view.line == live and now - view.at < 0.1
                and (look - view.look).Magnitude < 1e-4 and (origin - view.origin).Magnitude < 1e-3 then
                return true
            end
            view.line, view.at, view.look, view.origin = live, now, look, origin
            return false
        end
        local function truncate(pts, last)
            for j = #pts, last + 1, -1 do pts[j] = nil end
        end
        local function blendFor(look)
            local pitch = math.clamp(math.deg(math.asin(math.clamp(look.Y, -1, 1))), anchors[1].pitch, anchors[#anchors].pitch)
            local lo, hi = anchors[1], anchors[1]
            for i = 1, #anchors - 1 do
                if pitch <= anchors[i + 1].pitch then lo, hi = anchors[i], anchors[i + 1]; break end
            end
            return lo.pts, hi.pts, hi.pitch > lo.pitch and (pitch - lo.pitch) / (hi.pitch - lo.pitch) or 0
        end
        local buildPath = LPH_NO_VIRTUALIZE(function(origin, look, f)
            local r = Vector3.new(-f.Z, 0, f.X)
            local lo, hi, t = blendFor(look)
            local pts = table.create(#lo)
            local travelled = 0
            for k = 1, #lo do
                local q = lo[k]:Lerp(hi[k], t)
                local point = origin + r * q.X + Vector3.new(0, q.Y, 0) + f * q.Z
                pts[k] = point
                if k > 1 then
                    local step = point - pts[k - 1]
                    local len = step.Magnitude
                    if travelled + len > ST.currentLength then
                        pts[k] = pts[k - 1] + step.Unit * (ST.currentLength - travelled)
                        break
                    end
                    travelled += len
                end
            end
            return pts
        end)
        local clipToWorld = LPH_NO_VIRTUALIZE(function(pts)
            for k = 2, #pts do
                local hit = cast(pts[k - 1], pts[k])
                if hit then
                    truncate(pts, k)
                    pts[k] = hit.Position
                    return
                end
            end
        end)
        local renderConn = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if not enabled or not live or #anchors == 0 then return end
            local cam, root = Workspace.CurrentCamera, getRoot()
            if not cam or not root then return end
            local look, origin, now = cam.CFrame.LookVector, root.Position, os.clock()
            if viewUnchanged(look, origin, now) then return end
            local flat = Vector3.new(look.X, 0, look.Z)
            if flat.Magnitude < 1e-3 then return end
            refreshIgnore(now)
            local pts = buildPath(origin, look, flat.Unit)
            clipToWorld(pts)
            layout(live, pts)
        end))
        local connections = {}
        local function watch(holder)
            table.insert(connections, holder.AttributeChanged:Connect(function(name)
                if enabled and name:lower() == "style" then rebuild() end
            end))
        end
        watch(player)
        if player.Character then watch(player.Character) end
        table.insert(connections, player.CharacterAdded:Connect(function(char)
            watch(char)
            if enabled then rebuild() end
        end))
        genv.clear_trajectory_lines = function()
            renderConn:Disconnect()
            for _, c in ipairs(connections) do c:Disconnect() end
            folder:Destroy()
        end
        othsil:Toggle("Shot Trajectory", "Shows the trajectory of your style's base curve shot.", function(v)
            enabled = v
            if enabled then
                rebuild()
                folder.Parent = Workspace
            else
                folder.Parent = nil
            end
            if not Shared.suppressNotifs then notify("Shot Trajectory", enabled and "Enabled." or "Disabled.", 3) end
        end)
    end
    local VIM = game:GetService("VirtualInputManager")
    local qteEnabled = false
    local numberMap = {
        ["1"]="One",["2"]="Two",["3"]="Three",["4"]="Four",["5"]="Five",
        ["6"]="Six",["7"]="Seven",["8"]="Eight",["9"]="Nine",["0"]="Zero",
    }
    local function isShadeOfGreen(color)
        return color.G > color.R and color.G > color.B
    end
    local lastQTE = 0
    local function checkQTE()
        if not qteEnabled then return end
        local now = os.clock()
        if now - lastQTE < 0.03 then return end
        lastQTE = now
        local pg    = player:FindFirstChild("PlayerGui")
        local qteGUI= pg and pg:FindFirstChild("Qte")
        if qteGUI and qteGUI:FindFirstChild("QTE") then
            for _, desc in ipairs(qteGUI.QTE:QueryDescendants("Frame, TextLabel")) do
                if isShadeOfGreen(desc.BackgroundColor3) then
                    local tl = qteGUI.QTE:FindFirstChild("TextLabel")
                    if tl then
                        local keyName = numberMap[tl.Text] or tl.Text
                        local kc = Enum.KeyCode[keyName]
                        if kc then VIM:SendKeyEvent(true, kc, false, game); VIM:SendKeyEvent(false, kc, false, game) end
                    end
                    break
                end
            end
        end
    end
    local qteConn = nil
    othsil:Toggle("Auto QuickTimeEvent", "Automatically handles QTEs.", function(v)
        qteEnabled = v
        notify("QuickTimeEvent", qteEnabled and "Enabled." or "Disabled.", 1)
        if qteEnabled and not qteConn then
            qteConn = RunService.RenderStepped:Connect(checkQTE)
        elseif not qteEnabled and qteConn then
            qteConn:Disconnect(); qteConn = nil
        end
    end)
    local teamHighlightActive = false
    local highlightFolder     = nil
    local highlightConns      = {}
    local function cleanHighlights()
        if highlightFolder then highlightFolder:Destroy(); highlightFolder = nil end
    end
    local function applyHighlights()
        cleanHighlights()
        if not teamHighlightActive then return end
        highlightFolder = Instance.new("Folder")
        highlightFolder.Name = "ActiveTeamHighlights"; highlightFolder.Parent = game:GetService("CoreGui")
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= player and p.Character then
                local color = (p.Team == player.Team) and Color3.fromRGB(0,150,255) or Color3.fromRGB(255,50,50)
                local hl = Instance.new("Highlight"); hl.Name = p.Name.."_Highlight"
                hl.FillColor = color; hl.FillTransparency = 0.65
                hl.OutlineColor = color; hl.OutlineTransparency = 0.2
                hl.Adornee = p.Character; hl.Parent = highlightFolder
            end
        end
    end
    local highlightQueued = false
    local function queueHighlights()
        if highlightQueued then return end
        highlightQueued = true
        task.defer(function()
            highlightQueued = false
            applyHighlights()
        end)
    end
    othsil:Toggle("Team Highlighting", "Highlights teammates / enemies.", function(v)
        teamHighlightActive = v
        Shared.teamHighlight = teamHighlightActive
        notify("Team Highlighting", teamHighlightActive and "Enabled." or "Disabled.", 2)
        for _, c in ipairs(highlightConns) do c:Disconnect() end
        table.clear(highlightConns)
        if teamHighlightActive then
            applyHighlights()
            local function hook(p)
                if p ~= player then
                    highlightConns[#highlightConns+1] = p.CharacterAdded:Connect(function() task.wait(0.5); queueHighlights() end)
                end
                highlightConns[#highlightConns+1] = p:GetPropertyChangedSignal("Team"):Connect(queueHighlights)
            end
            for _, p in ipairs(Players:GetPlayers()) do hook(p) end
            highlightConns[#highlightConns+1] = Players.PlayerAdded:Connect(hook)
            highlightConns[#highlightConns+1] = Players.PlayerRemoving:Connect(queueHighlights)
            task.spawn(function()
                while teamHighlightActive do
                    task.wait(0.5)
                    if not teamHighlightActive or not highlightFolder then break end
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= player and p.Character and not highlightFolder:FindFirstChild(p.Name.."_Highlight") then
                            applyHighlights(); break
                        end
                    end
                end
            end)
        else
            cleanHighlights()
        end
    end)
    genv.AutoStealState = genv.AutoStealState or { enabled = false, connections = {} }
    local stealState = genv.AutoStealState
    local STEAL_ANIM = "rbxassetid://87049473772388"
    othsil:Toggle("Auto Steal Ball", "Steals when opponent whiffs a counter.", function(v)
        stealState.enabled = v
        local function stareAt(targetHRP)
            local hrp = getRoot(); if not hrp or not targetHRP then return end
            if (hrp.Position - targetHRP.Position).Magnitude > 30 then return end
            local start = tick(); local conn
            conn = RunService.RenderStepped:Connect(function()
                if not stealState.enabled or tick() - start > 0.5 then conn:Disconnect(); return end
                local pos = hrp.Position; local tpos = targetHRP.Position
                hrp.CFrame = CFrame.lookAt(pos, Vector3.new(tpos.X, pos.Y, tpos.Z))
                fireBase({{"tackle"}})
            end)
        end
        local function hookChar(char)
            local hum      = char:WaitForChild("Humanoid")
            local animator = hum:WaitForChild("Animator")
            local conn = animator.AnimationPlayed:Connect(function(track)
                if not stealState.enabled then return end
                if track.Animation and track.Animation.AnimationId == STEAL_ANIM then
                    stareAt(char:FindFirstChild("HumanoidRootPart"))
                end
            end)
            table.insert(stealState.connections, conn)
        end
        local function hookPlayer(plr)
            if plr == player then return end
            if plr.Character then task.spawn(hookChar, plr.Character) end
            table.insert(stealState.connections, plr.CharacterAdded:Connect(hookChar))
        end
        if not v then
            for _, c in ipairs(stealState.connections) do c:Disconnect() end
            table.clear(stealState.connections)
            notify("Auto Steal", "Disabled.", 2); return
        end
        notify("Auto Steal", "Enabled.", 2)
        for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
        table.insert(stealState.connections, Players.PlayerAdded:Connect(hookPlayer))
    end)
    local nocutscene = false
    othsil:Toggle("No Cutscene", "Disables cutscenes.", function(v)
        nocutscene = v
        notify("No Cutscene", nocutscene and "Enabled." or "Disabled.", 1)
        local tempFolder = SoundService:FindFirstChild("Nexaratemp") or Instance.new("Folder", SoundService)
        tempFolder.Name = "Nexaratemp"
        local crowdSound = SoundService:FindFirstChild("football-crowd-3-69245") or tempFolder:FindFirstChild("football-crowd-3-69245")
        if nocutscene then
            if crowdSound and crowdSound:IsDescendantOf(SoundService) then
                local clone = crowdSound:Clone(); clone.Parent = tempFolder
                crowdSound:Stop(); crowdSound:Destroy()
            end
        else
            local stored = tempFolder:FindFirstChild("football-crowd-3-69245")
            if stored then stored.Parent = SoundService; stored:Play() end
        end
    end)
    local iframeState = { enabled = false, activeDots = {}, updateInterval = 0.2, addedConn = nil }
    othsil:Toggle("IFrame Indicator", "Green = iFrame off, Red = on.", function(v)
        iframeState.enabled = v
        notify("IFrame Indicator", iframeState.enabled and "Enabled." or "Disabled.", 3)
        local charsFolder = Workspace:FindFirstChild("characters"); if not charsFolder then return end
        local function createDot(char)
            if iframeState.activeDots[char] then return end
            local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
            local gui = Instance.new("BillboardGui"); gui.Name = "IframeDot"
            gui.Size = UDim2.new(0,12,0,12); gui.StudsOffset = Vector3.new(0,3,0)
            gui.AlwaysOnTop = true; gui.Adornee = hrp; gui.Parent = hrp
            local dot = Instance.new("Frame"); dot.Size = UDim2.new(0,6,0,6)
            dot.Position = UDim2.new(0.5,-3,0.5,-3); dot.BorderSizePixel = 0
            dot.BackgroundColor3 = Color3.fromRGB(128,128,128); dot.Parent = gui
            iframeState.activeDots[char] = dot
        end
        local function updateDot(char, dot)
            local st    = char:FindFirstChild("state")
            local iframe= st and st:FindFirstChild("iframe")
            local tint = Color3.fromRGB(128,128,128)
            if iframe and iframe:IsA("BoolValue") then
                tint = iframe.Value and Color3.fromRGB(255,0,0) or Color3.fromRGB(0,255,0)
            end
            if dot.BackgroundColor3 ~= tint then dot.BackgroundColor3 = tint end
        end
        if iframeState.addedConn then iframeState.addedConn:Disconnect(); iframeState.addedConn = nil end
        if iframeState.enabled then
            for _, char in ipairs(charsFolder:GetChildren()) do createDot(char) end
            iframeState.addedConn = charsFolder.ChildAdded:Connect(function(char)
                task.wait(0.5); if iframeState.enabled then createDot(char) end
            end)
            task.spawn(function()
                while iframeState.enabled do
                    for char, dot in pairs(iframeState.activeDots) do
                        if char.Parent then updateDot(char, dot) else iframeState.activeDots[char] = nil end
                    end
                    for _, char in ipairs(charsFolder:GetChildren()) do
                        if not iframeState.activeDots[char] then createDot(char) end
                    end
                    task.wait(iframeState.updateInterval)
                end
            end)
        else
            for _, dot in pairs(iframeState.activeDots) do
                if dot and dot.Parent then dot.Parent:Destroy() end
            end
            iframeState.activeDots = {}
        end
    end)
    othsil:Button("Auto QuickTimeEvent (Mobile Version)", "Automatically does QTEs on mobile. Rejoin to disable.", function()
        task.spawn(function() local ok, err = pcall(INLINE_MODULES.mobile_autoqte); if not ok then warn("[Nexara] Mobile QTE: " .. tostring(err)) end end)
    end)
    othsil:Button("Fix Duplicate Ball", "Removes duplicate balls if they exist.", function()
        for _, obj in ipairs(Workspace.Terrain:QueryDescendants("MeshPart")) do
            if obj.Name == "Ball" then obj:Destroy() end
        end
    end)
    local formlessKey = Enum.KeyCode.Y
    local formlessState = { enabled = false, inputConnection = nil }
    local function notiyFormless(text) notify("Auto Formless", text, 2) end
    othsil:Toggle("Auto Formless", "Shidou only formless macro.", function(v)
        formlessState.enabled = v
        notiyFormless(formlessState.enabled and "Enabled." or "Disabled.")
        if formlessState.inputConnection then formlessState.inputConnection:Disconnect(); formlessState.inputConnection = nil end
        if not formlessState.enabled then return end
        formlessState.inputConnection = UserInputService.InputBegan:Connect(function(input, gp)
            if gp or input.KeyCode ~= formlessKey then return end
            if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then return end
            local char = player.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end
            hum.AutoRotate = false
            local cam  = Workspace.CurrentCamera
            local flipped = cam.CFrame * CFrame.Angles(0, math.rad(180), 0)
            cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = flipped
            task.delay(0.1, function()
                local c = player.Character
                if c and c:FindFirstChildOfClass("Humanoid") then
                    cam.CameraSubject = c:FindFirstChildOfClass("Humanoid")
                    cam.CameraType = Enum.CameraType.Custom
                end
                if hum and hum.Parent then hum.AutoRotate = true end
            end)
            task.wait(0.15)
            local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://76587445975710"
            hum:LoadAnimation(anim):Play()
            local dir = hrp.CFrame.LookVector
            fireBase({{"kick", 25, false, vector.create(dir.X*0.5, 1, dir.Z*0.5)}})
            fireBase({{"skill1"}})
        end)
    end)
    othsil:Textbox("Formless Keybind", "Enter Key (Example: Y, V, L.)", function(text)
        local formatted = tostring(text):gsub("%s+","")
        local ok, key = pcall(function() return Enum.KeyCode[formatted] end)
        if ok and key then formlessKey = key; notiyFormless("Bind Set To: " .. key.Name)
        else formlessKey = Enum.KeyCode.Y; notiyFormless("Invalid Key. Bind Is Now Y.") end
    end)
    local quickComboEnabled = false
    othsil:Toggle("Quick Combo (3+Space+1)", "Press H to execute 3 + Space + 1.", function(v) quickComboEnabled = v end)
    local function runCombo()
        VIM:SendKeyEvent(true, Enum.KeyCode.Three, false, game)
        VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        VIM:SendKeyEvent(true, Enum.KeyCode.One, false, game)
        task.wait(0.05)
        VIM:SendKeyEvent(false, Enum.KeyCode.Three, false, game)
        VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        VIM:SendKeyEvent(false, Enum.KeyCode.One, false, game)
    end
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or not quickComboEnabled then return end
        if input.KeyCode == Enum.KeyCode.H then task.spawn(runCombo) end
    end))
end
do
    local mobile  = Tabs.mobile:Folder("Mobile Silent", "Silent/Mobile Silent Features.")
    local mobilesim = Tabs.mobile:Folder("Mobile Simulation", "Silent/Mobile Simulation Features.")
    local function makeDraggable(frame)
        local dragging, dragInput, dragStart, startPos
        frame.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; dragStart = input.Position; startPos = frame.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then dragging = false end
                end)
            end
        end)
        frame.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end)
        local dragConn = trackConn(UserInputService.InputChanged:Connect(function(input)
            if input == dragInput and dragging then
                local delta = input.Position - dragStart
                frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+delta.X, startPos.Y.Scale, startPos.Y.Offset+delta.Y)
            end
        end))
        frame.Destroying:Once(function() dragConn:Disconnect() end)
    end
    local function mobileButtonToggle(guiName, text, onPress)
        local gui = nil
        return function()
            if gui then gui:Destroy(); gui = nil; return end
            local sg = Instance.new("ScreenGui"); sg.Name = guiName; sg.ResetOnSpawn = false
            sg.Parent = player:WaitForChild("PlayerGui"); gui = sg
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0,60,0,60); btn.Position = UDim2.new(0.5,-50,0.5,-50)
            btn.AnchorPoint = Vector2.new(0.5,0.5); btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
            btn.BorderSizePixel = 0; btn.Text = text; btn.TextColor3 = Color3.fromRGB(220,220,220)
            btn.Font = Enum.Font.GothamMedium; btn.TextSize = 20; btn.AutoButtonColor = true; btn.Parent = sg
            local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(0,8); cr.Parent = btn
            btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(35,35,35) end)
            btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(15,15,15) end)
            btn.Activated:Connect(onPress); makeDraggable(btn)
        end
    end
    local function formlessTrigger()
        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then return end
        local char = player.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end
        hum.AutoRotate = false
        local cam = Workspace.CurrentCamera
        local flipped = cam.CFrame * CFrame.Angles(0, math.rad(180), 0)
        cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = flipped
        task.delay(0.1, function()
            local c = player.Character
            if c and c:FindFirstChildOfClass("Humanoid") then
                cam.CameraSubject = c:FindFirstChildOfClass("Humanoid")
                cam.CameraType = Enum.CameraType.Custom
            end
            if hum and hum.Parent then hum.AutoRotate = true end
        end)
        task.wait(0.15)
        local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://76587445975710"
        hum:LoadAnimation(anim):Play()
        local dir = hrp.CFrame.LookVector
        fireBase({{"kick", 25, false, Vector3.new(dir.X*0.5, 1, dir.Z*0.5)}})
        fireBase({{"skill1"}})
    end
    local function airDribbleTrigger()
        local char = player.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end
        local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://76587445975710"
        hum:LoadAnimation(anim):Play()
        local dir = hrp.CFrame.LookVector
        fireBase({{"kick", 28, false, Vector3.new(dir.X*0.75, 0.65, dir.Z*0.75)}})
    end
    local toggleFormlessBtn    = mobileButtonToggle("FormlessMobile",    "Formless",    formlessTrigger)
    local toggleAirDribbleBtn  = mobileButtonToggle("AirDribbleMobile",  "Air Dribble", airDribbleTrigger)
    mobile:Button("Auto Formless (Mobile Button.)",  "Click again to remove.", toggleFormlessBtn)
    mobile:Button("Air Dribble (Mobile Button)",     "Click again to remove.", toggleAirDribbleBtn)
    local toggleMetavisionBtn = mobileButtonToggle("MetavisionMobile", "Meta", function()
        if Shared.toggleMetavision then Shared.toggleMetavision() end
    end)
    mobile:Button("Metavision (Mobile Button)", "Toggles Metavision (Silent). Click again to remove.", toggleMetavisionBtn)
    local toggleMovementBtn = mobileButtonToggle("MovementBuffsMobile", "Move", function()
        if Shared.toggleMovementBuffs then Shared.toggleMovementBuffs() end
    end)
    mobile:Button("Movement Buffs (Mobile Button)", "Toggles Distance Move Buffs. Click again to remove.", toggleMovementBtn)
    genv.MobileKeySystem = genv.MobileKeySystem or { key = "", buttons = {} }
    local keyAliases = {
        leftalt="LeftAlt", rightalt="RightAlt", leftshift="LeftShift", rightshift="RightShift",
        leftctrl="LeftControl", rightctrl="RightControl", enter="Return", returnkey="Return",
        space="Space", backspace="Backspace", delete="Delete", tab="Tab", escape="Escape",
    }
    local function normalizeKey(key)
        if not key then return nil end
        key = tostring(key):gsub("%s+",""):lower()
        if keyAliases[key] then return keyAliases[key] end
        if key:find("mouse") then return nil end
        if #key == 1 and key:match("%a") then return key:upper() end
        if key:match("^%d$") then return key end
        return key:sub(1,1):upper() .. key:sub(2)
    end
    mobilesim:Textbox("Key To Simulate", "Enter Key (Example: C, Z, LeftAlt.)", function(v)
        genv.MobileKeySystem.key = normalizeKey(v)
    end)
    mobilesim:Button("Create Mobile PC Key", "Creates a mobile PC key button.", function()
        local key = genv.MobileKeySystem.key; if not key then return end
        local sg = Instance.new("ScreenGui"); sg.Name = "MobileKey_"..key; sg.ResetOnSpawn = false
        sg.Parent = player:WaitForChild("PlayerGui")
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0,60,0,60); btn.Position = UDim2.new(0.5, math.random(-150,150), 0.5, math.random(-150,150))
        btn.AnchorPoint = Vector2.new(0.5,0.5); btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
        btn.BorderSizePixel = 0; btn.Text = key; btn.Transparency = 0.4
        btn.TextColor3 = Color3.fromRGB(220,220,220); btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 20; btn.Parent = sg
        local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,8); corner.Parent = btn
        btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(35,35,35) end)
        btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(15,15,15) end)
        btn.Activated:Connect(function()
            local VIM2 = game:GetService("VirtualInputManager")
            VIM2:SendKeyEvent(true, key, false, game); task.wait()
            VIM2:SendKeyEvent(false, key, false, game)
        end)
        makeDraggable(btn); table.insert(genv.MobileKeySystem.buttons, sg)
    end)
    mobilesim:Button("Remove Mobile PC Keys", "Removes all mobile PC keys.", function()
        for _, v in ipairs(genv.MobileKeySystem.buttons) do if v then v:Destroy() end end
        table.clear(genv.MobileKeySystem.buttons)
    end)
end
do
    misctab:Button("Infinite Yield", function()
        compile(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end)
    misctab:Button("Rejoin", "Rejoins the current server.", function()
        local TS = game:GetService("TeleportService")
        notify("Rejoin", "Rejoining...", 2)
        if #Players:GetPlayers() <= 1 then
            player:Kick("\nRejoining..."); task.wait(); TS:Teleport(game.PlaceId, player)
        else TS:TeleportToPlaceInstance(game.PlaceId, game.JobId, player) end
    end)
    local function tp(label, cf)
        teleporttab:Button(label, function() player.Character.HumanoidRootPart.CFrame = cf end)
    end
    tp("Middle Field",   CFrame.new(-540, 3, 1274))
    tp("Commentator Area",CFrame.new(-6, 2, 3237))
    tp("Goal Box (A)",   CFrame.new(-537, 3, 1575))
    tp("Goal Box (B)",   CFrame.new(-534, 3, 974))
    misctab:Toggle("Enable All Dubs / Voicelines", "Enables dub voicelines for all styles.", function(sts)
        local setting = player:FindFirstChild("setting"); if not setting then return end
        for _, name in ipairs({
            "dub_yukimiya","dubVoicelines","britishaikuevil","dub_barou","dub_chigiri",
            "dub_donlorenzo","dub_gagamaru","dub_isagi","dub_kaiser","dub_karasu",
            "dub_kunigami","dub_masterylorenzo","dub_nagi","dub_otoya","dub_rin",
            "dub_sae","dub_what",
        }) do
            local dub = setting:FindFirstChild(name); if dub then dub.Value = sts end
        end
        notify("Dub Voicelines", sts and "Enabled." or "Disabled.", 1)
    end)
    misctab:Section("Bug Fixes")
    misctab:Label("Features To Fix In Game Bugs That May Occur.")
    do
        -- Void Bug Fix: remembers the last grounded CFrame and puts the character back there when it
        -- drops below VOID_Y (teleport-to-void bugs / scripts). Also cancels Permanent Break Ball.
        local VOID_Y, CHECK_EVERY, LOG_EVERY = 2, 0.1, 0.25
        local vs: { [string]: any } = { id = 0, on = false }
        local function attachVoid(char)
            vs.root, vs.hum, vs.last = nil, nil, nil
            local id = vs.id
            task.spawn(function()
                local root, hum = char:WaitForChild("HumanoidRootPart", 10), char:WaitForChild("Humanoid", 10)
                if id == vs.id and root and hum then vs.root, vs.hum = root, hum end
            end)
        end
        local function guardStep(logged)
            local root, hum = vs.root, vs.hum
            if not (root and root.Parent and hum and hum.Health > 0) then return logged end
            if root.Position.Y < VOID_Y then
                if not vs.last then return logged end
                root.CFrame = vs.last
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                task.wait(0.5)
                return logged
            end
            if os.clock() - logged >= LOG_EVERY and hum.FloorMaterial ~= Enum.Material.Air then
                vs.last = root.CFrame
                return os.clock()
            end
            return logged
        end
        misctab:Toggle("Void Bug Fix", "Protects Against Teleport To Void Bug / Scripts, Disables Permanent Break Ball.", function(state)
            vs.on = state
            vs.id += 1
            if vs.conn then vs.conn:Disconnect(); vs.conn = nil end
            vs.root, vs.hum, vs.last = nil, nil, nil
            if not state then notify("Void Bug Fix", "Disabled.", 3); return end
            local id = vs.id
            vs.conn = player.CharacterAdded:Connect(attachVoid)
            if player.Character then attachVoid(player.Character) end
            task.spawn(function()
                local logged = 0
                while vs.id == id do
                    logged = guardStep(logged)
                    task.wait(CHECK_EVERY)
                end
            end)
            notify("Void Bug Fix", "Enabled.", 3)
        end)
    end
    misctab:Section("Emotes")
    local function getAnimator()
        local char = player.Character or player.CharacterAdded:Wait()
        return char:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator")
    end
    local function emoteToggle(label, animId, soundName, soundId, configureSound)
        local on = false
        misctab:Toggle(label, function(v)
            on = v
            local animator = getAnimator()
            if on then
                local anim = Instance.new("Animation"); anim.AnimationId = animId
                animator:LoadAnimation(anim):Play()
                local sound = Instance.new("Sound"); sound.Name = soundName
                sound.SoundId = soundId; sound.Looped = true
                if configureSound then configureSound(sound) end
                sound.Parent = SoundService; sound:Play()
            else
                for _, t in ipairs(animator:GetPlayingAnimationTracks()) do t:Stop() end
                local es = SoundService:FindFirstChild(soundName); if es then es:Stop(); es:Destroy() end
            end
        end)
    end
    emoteToggle("Toosie Slide", "rbxassetid://95959941666543","Toosie Slide","rbxassetid://1845341094")
    emoteToggle("Sae Pose",     "rbxassetid://136812327261825","Sae Pose","rbxassetid://1843404009", function(s) s.Volume=1 end)
    emoteToggle("Assumptions",  "rbxassetid://108778663919542","Assumptions","rbxassetid://137023124734348", function(s)
        s.PlaybackSpeed=0.17; s.Volume=0.6
        local eq=Instance.new("EqualizerSoundEffect"); eq.LowGain=10; eq.MidGain=0; eq.HighGain=4; eq.Parent=s
    end)
    misctab:Button("Akuma Taunt", function()
        local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://111005363990501"
        local track = getAnimator():LoadAnimation(anim)
        local sound = Instance.new("Sound"); sound.Name = "Akuma Taunt"
        sound.SoundId = "rbxassetid://133370927301258"; sound.Volume = 10; sound.Parent = SoundService
        track:Play(); sound:Play(); sound.Ended:Connect(function() sound:Destroy() end)
    end)
    misctab:Button("Cartoon Fall", function()
        local soundIds = {"rbxassetid://8663054927","rbxassetid://4979513906"}
        local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://98064370044269"
        local track = getAnimator():LoadAnimation(anim)
        local sound = Instance.new("Sound"); sound.Name = "Ragdoll"; sound.Volume = 10; sound.Parent = SoundService
        local idx = 1
        local function playNext()
            if idx <= #soundIds then
                sound.SoundId = soundIds[idx]; sound:Play()
                sound.Ended:Once(function() idx += 1; playNext() end)
            else sound:Destroy() end
        end
        track:Play(); playNext()
    end)
    misctab:Button("Spit", function()
        local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://97257010665720"
        local track = getAnimator():LoadAnimation(anim)
        local sound = Instance.new("Sound"); sound.Name = "Spit"
        sound.SoundId = "rbxassetid://18111052648"; sound.Volume = 2; sound.Parent = SoundService
        track:Play(); sound:Play(); sound.Ended:Connect(function() sound:Destroy() end)
    end)
end
do
    exploittab:Button("Auto Counter Info", "Keybinds for the Auto Counter features (Assist tab).", function()
        notify("Auto Counter Info", "Dribble: Z, T-Special: L.", 10)
        task.wait(0.5)
        notify("Auto Counter Info", "C1: X, C2: C, C3: V, C4: N, C5: M.", 10)
    end)
    exploittab:Section("Semi-Private Server")
    exploittab:Label("Semi-Private Server: People MAY still join.")
    exploittab:Button("Semi-Private Server Info", "Instructions.", function()
        notify("Semi-Private Server Info","If you end up in a server with another player, block someone.",10)
        task.wait(0.5)
        notify("Semi-Private Server Info","After blocking, run the feature to create a server again!",10)
    end)
    exploittab:Button("Semi-Private Server (Method: 11v11)", "Joins the server with the fewest players.", function()
        local PLACE = 110601443400671
        local TS, HS = game:GetService("TeleportService"), game:GetService("HttpService")
        notify("Semi-Private Server", "Searching for the emptiest server...", 3)
        local best, cursor = nil, ""
        for _ = 1, 5 do
            local src = fetch(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100%s")
                :format(PLACE, cursor ~= "" and "&cursor=" .. cursor or ""))
            local ok, data = pcall(HS.JSONDecode, HS, src or "")
            if not (ok and type(data) == "table" and type(data.data) == "table") then break end
            for _, s in ipairs(data.data) do
                if s.id ~= game.JobId and tonumber(s.playing) and (not best or s.playing < best.playing) then best = s end
            end
            if (best and best.playing <= 1) or not data.nextPageCursor then break end
            cursor = data.nextPageCursor
        end
        if best then
            notify("Semi-Private Server", ("Joining server with %d player(s)."):format(best.playing), 3)
            TS:TeleportToPlaceInstance(PLACE, best.id, player)
        else
            notify("Semi-Private Server", "No public server found, creating a new one.", 3)
            TS:Teleport(PLACE, player)
        end
    end)
    exploittab:Section("Instant Disconnect")
    exploittab:Label("Instant Disconnect: auto-disconnects if too many players join.")
    local dcState = { limit = nil, enabled = false }
    local checkDisconnect
    exploittab:Textbox("Instant Disconnect", "Disconnect if more than N players join.", function(v)
        dcState.limit = tonumber(v)
    end)
    exploittab:Toggle("Enable Instant Disconnect", "Toggles the above feature.", function(v)
        dcState.enabled = v; notify("Instant Disconnect", v and "Enabled." or "Disabled.")
        if v then task.defer(checkDisconnect) end
    end)
    function checkDisconnect()
        if dcState.enabled and dcState.limit and #Players:GetPlayers() > dcState.limit then
            player:Kick("Instant Disconnect Has Been Triggered.")
        end
    end
    trackConn(Players.PlayerAdded:Connect(checkDisconnect))
    exploittab:Section("Farming Safety")
    exploittab:Label("Farming Safety Mode: Protects You While Farming.")
    local safety = { limit = nil, enabled = false, active = false, resumeKick = false, savedCF = nil, seq = 0 }
    local SAFE = { goalFarm = Vector3.new(-765, 3, 1304), saveFarm = Vector3.new(-805, 3, 1100), kickSpot = Vector3.new(-426, 1705, 1443) }
    local safePad = Workspace:FindFirstChild("NexaraSafetyPad") or Instance.new("Part")
    safePad.Name = "NexaraSafetyPad"; safePad.Size = Vector3.new(512, 1, 512); safePad.Transparency = 1
    safePad.Anchored = true; safePad.Position = Vector3.new(-426, 1700, 1443); safePad.Parent = Workspace
    local function pivotTo(pos)
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        char:PivotTo(CFrame.new(pos))
    end
    local function pivotNear(pos)
        local a, d = math.random() * math.pi * 2, math.sqrt(math.random()) * 50
        pivotTo(pos + Vector3.new(math.cos(a) * d, 3, math.sin(a) * d))
    end
    exploittab:Textbox("Safety Player Limit", "Set the player limit before the farm protects you.", function(v)
        safety.limit = tonumber(v)
    end)
    exploittab:Toggle("Enable Farming Safety Mode", "Toggles the above feature.", function(v)
        safety.enabled = v
        notify("Farming Safety Mode", v and "Enabled." or "Disabled.", 2)
    end)
    exploittab:Section("Goal Farm")
    exploittab:Label("Goal Farming: Use At Your Own Risk.")
    local gfs: { [string]: any } = {
        Enabled = false, CFConn = nil, RenderConn = nil, StopAt = nil,
    }
    local farmmode       = "Solo Farm"
    local teamSwitching  = false
    local lastResetTime  = 0
    local map, GoalAGoal, GoalBGoal
    local function resolveMap()
        map       = Workspace:WaitForChild("map")
        GoalAGoal = map:WaitForChild("Agoal")
        GoalBGoal = map:WaitForChild("Bgoal")
    end
    local function checkScoreCondition()
        local pg = player:FindFirstChild("PlayerGui")
        local hotbar = pg and pg:FindFirstChild("Hotbar")
        local homeL  = hotbar and hotbar:FindFirstChild("Home")
        local awayL  = hotbar and hotbar:FindFirstChild("Away")
        if homeL and awayL then
            local hg = tonumber(homeL.Text:match(":%s*(%d+)")) or 0
            local ag = tonumber(awayL.Text:match("(%d+)%s*:")) or 0
            if math.abs(hg - ag) >= 4 and not (hg >= 10 and ag >= 10) then
                return os.clock() - lastResetTime >= 60
            end
        end
        return false
    end
    local function firePacketsIfNear()
        local root = getRoot(); if not root then return end
        if (root.Position - Vector3.new(-371,13,-1599)).Magnitude <= 15
            or (root.Position - Vector3.new(-196,13,-1599)).Magnitude <= 15 then
            selectRole(1, "A")
            selectRole(1, "B")
        end
    end
    local currentTrackedTeam = nil
    local function fireOppositeTeamPacket(cachedTeam)
        local teamToUse = cachedTeam or currentTrackedTeam or (player.Team and player.Team.Name) or "A"
        local nextTeam = (teamToUse == "A") and "B" or "A"
        selectRole(1, nextTeam)
        currentTrackedTeam = nextTeam
    end
    local function disableCollisionBoxes()
        local gk = map:FindFirstChild("gkbarriar")
        if gk then
            local a, b = gk:FindFirstChild("A"), gk:FindFirstChild("B")
            if a then a.CanCollide = false end; if b then b.CanCollide = false end
        end
        GoalAGoal.CanCollide = false; GoalBGoal.CanCollide = false
    end
    local function stealBall()
        local root = getRoot(); local ball = getBall()
        if root and ball then task.wait(0.5); root.CFrame = CFrame.new(ball.Position.X, 0, ball.Position.Z) end
        for _, opp in pairs(Players:GetPlayers()) do
            if opp ~= player and opp.Character then
                local ob = opp.Character:FindFirstChild("Ball")
                local or_ = opp.Character:FindFirstChild("HumanoidRootPart")
                if ob and or_ and root then
                    task.wait(0.5); root.CFrame = ob.CFrame; fireBase({{"tackle"}})
                end
            end
        end
    end
    local function stopGoalFarm()
        if not gfs.Enabled then return end; gfs.Enabled = false
        if gfs.CFConn then gfs.CFConn:Disconnect(); gfs.CFConn = nil end
        if gfs.RenderConn then gfs.RenderConn:Disconnect(); gfs.RenderConn = nil end
        notify("Goal Farm", "Target Reached! :3", 2)
    end
    local function trackGoalsLoop()
        task.spawn(function()
            local goals = player:WaitForChild("leaderstats"):WaitForChild("goals")
            while gfs.Enabled do
                task.wait(1)
                if gfs.StopAt and goals.Value >= gfs.StopAt then stopGoalFarm(); return end
            end
        end)
    end
    exploittab:Dropdown("Goal Farm Method", {"Solo Farm", "Alt Farm (FAST)"}, function(v)
        farmmode = v; notify("Goal Farm Method", "Farming Method: " .. farmmode, 3)
    end)
    exploittab:Button("Goal Farm Info", "Instructions.", function()
        notify("Goal Farm Info","Solo Mode: Score on BOTH TEAMS must be zero or above 15-20 goals each.",10)
        task.wait(0.5)
        notify("Goal Farm Info","Alt Mode: Turn on for BOTH ACCOUNTS on SEPARATE TEAMS.",10)
    end)
    exploittab:Toggle("Goal Farm", "Automatically farms goals.", function(v)
        gfs.Enabled = v
        notify("Goal Farm", gfs.Enabled and "Enabled." or "Disabled.", 1)
        if gfs.Enabled then
            resolveMap()
            if player.Team then currentTrackedTeam = player.Team.Name end
            gfs.CFConn = player.CharacterAdded:Connect(function()
                task.wait(1); if gfs.Enabled and not teamSwitching then firePacketsIfNear() end
            end)
            task.spawn(function()
                repeat task.wait() until player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                if gfs.Enabled and not teamSwitching then firePacketsIfNear() end
            end)
            gfs.RenderConn = RunService.RenderStepped:Connect(function()
                if not gfs.Enabled or gfs.busy or safety.active then return end
                gfs.busy = true
                pcall(function()
                    if os.clock() - (gfs.scoreAt or 0) >= 0.5 then
                        gfs.scoreAt = os.clock()
                        gfs.scoreMet = checkScoreCondition()
                    end
                    local conditionMet = gfs.scoreMet
                    if farmmode == "Solo Farm" and (teamSwitching or conditionMet) then
                        if not teamSwitching then
                            teamSwitching = true; lastResetTime = os.clock()
                            task.spawn(function()
                                local teamBeforeReset = player.Team and player.Team.Name or currentTrackedTeam or "A"
                                local hum = getHumanoid()
                                if hum then hum.Health = 0 end
                                task.wait(8)
                                local timeout = 0
                                while timeout < 30 do
                                    if getRoot() then break end
                                    task.wait(0.1); timeout += 1
                                end
                                task.wait(0.5)
                                fireOppositeTeamPacket(teamBeforeReset)
                                task.wait(0.2)
                                teamSwitching = false
                            end)
                        end; return
                    end
                    if not ingame() then return end
                    disableCollisionBoxes(); stealBall()
                    if hasball() then
                        local root   = getRoot()
                        local target = player.Team.Name == "A" and GoalBGoal or GoalAGoal
                        if root and target then
                            task.wait(0.75); root.CFrame = target.CFrame; task.wait(0.175)
                            fireBase({{"kick", 50, false, vector.create(0,1,0)}})
                            if not teamSwitching then firePacketsIfNear() end
                        end
                    end
                end)
                gfs.busy = false
            end)
            trackGoalsLoop()
        else stopGoalFarm() end
    end)
    exploittab:Textbox("Goal Target", "Enter goal count to stop farming at.", function(v)
        local num = tonumber(v)
        if num then gfs.StopAt = num; notify("Goal Target","Goal Target: "..num, 2)
        else gfs.StopAt = math.huge; notify("Goal Target","Invalid. Farm will be infinite.", 2) end
    end)
    exploittab:Section("Save Farm")
    exploittab:Label("Save Farming: Use At Your Own Risk.")
    exploittab:Button("Save Farm Info", "Instructions.", function()
        notify("Save Farm Info", "Use when score is tied. Farming account = GK on TEAM A, helper account = CF on TEAM B.", 10)
    end)
    exploittab:Button("Farming Account Position TP", "Use on the FARMING account before Automatic Kicking.", function()
        local map = Workspace:FindFirstChild("map"); if not (map and map:FindFirstChild("Agoal") and player.Character) then return end
        player.Character:PivotTo(CFrame.new(map.Agoal.Position + Vector3.new(-26.38, -4.69, -20.02)) * CFrame.Angles(-3.14, 1.56, 3.14))
    end)
    exploittab:Button("Helper Account Position TP", "Use on the HELPER account before Automatic Kicking.", function()
        local map = Workspace:FindFirstChild("map"); if not (map and map:FindFirstChild("Agoal") and player.Character) then return end
        player.Character:PivotTo(CFrame.new(map.Agoal.Position + Vector3.new(-61.76, -4.64, -20.32)) * CFrame.Angles(3.14, -1.56, 3.14))
    end)
    local kick = { power = 22, enabled = false, conn = nil, id = 0 }
    exploittab:Textbox("Kick Power", "Power of Automatic Kicking (default 22).", function(v)
        local n = tonumber(v)
        kick.power = n or 22
        notify(n and "Kick Power Updated" or "Invalid Number", n and ("Power: " .. n) or "Power set to default.", 1.5)
    end)
    local function stopAutoKick()
        kick.enabled = false; kick.id += 1
        if kick.conn then kick.conn:Disconnect(); kick.conn = nil end
    end
    local function startAutoKick(recoverFirst)
        stopAutoKick()
        kick.enabled = true
        local id, last, recovering = kick.id, 0, recoverFirst == true
        local conn
        conn = RunService.Heartbeat:Connect(function()
            if not kick.enabled or kick.id ~= id then conn:Disconnect(); return end
            if safety.active then return end
            local root = getRoot()
            if recovering then
                if not root then return end
                local loose = getBall()
                if loose then root.CFrame = CFrame.new(loose.Position); return end
                recovering = false
                if safety.savedCF then root.CFrame = safety.savedCF end
                safety.savedCF = nil
                last = os.clock()
                return
            end
            if not (root and hasball()) then return end
            local now = os.clock()
            if now - last < 0.1 then return end
            last = now
            local look = root.CFrame.LookVector
            fireBase({{"kick", kick.power, false, vector.create(look.X, look.Y, look.Z)}})
        end)
        kick.conn = conn
    end
    exploittab:Toggle("Automatic Kicking", "Automatically kicks the ball in front of you.", function(v)
        if v then startAutoKick(false) else stopAutoKick() end
        notify("Automatic Kicking", v and "Enabled." or "Disabled.", 1)
    end)
    local function enterSafety()
        safety.seq += 1
        local id = safety.seq
        safety.resumeKick = kick.enabled
        if not (gfs.Enabled or safety.resumeKick) then return end
        local root = getRoot()
        if safety.resumeKick and root then safety.savedCF = root.CFrame end
        if safety.resumeKick then stopAutoKick() end
        local afk = gfs.Enabled and SAFE.goalFarm or SAFE.saveFarm
        local needsBall = safety.resumeKick
        local function stale() return safety.seq ~= id or not safety.active end
        task.spawn(function()
            task.wait(0.1); if stale() then return end
            if needsBall then
                while not hasball() do task.wait(0.1); if stale() then return end end
            end
            pivotTo(SAFE.kickSpot)
            task.wait(0.3); if stale() then return end
            fireBase({{"kick", 1, false, vector.create(0, 1, 0)}})
            task.wait(0.3); if stale() then return end
            pivotNear(afk)
        end)
    end
    local function exitSafety()
        safety.seq += 1
        if safety.resumeKick then startAutoKick(true) end
        safety.resumeKick = false
    end
    local safetyCheckAt = 0
    trackConn(RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
        if not safety.enabled and not safety.active then return end
        if os.clock() - safetyCheckAt < 0.5 then return end
        safetyCheckAt = os.clock()
        local should = safety.enabled and safety.limit ~= nil and #Players:GetPlayers() > safety.limit
        if should == safety.active then return end
        safety.active = should
        if should then
            notify("Farming Safety Mode", "Too many players, farms turned off.", 3)
            enterSafety()
        else
            notify("Farming Safety Mode", "Clear, farms resumed.", 3)
            exitSafety()
        end
    end)))
    exploittab:Section("Anti AFK")
    exploittab:Label("Anti AFK: Useful for alts farming goals / saves.")
    local antiAFK, lastInput = false, os.clock()
    trackConn(UserInputService.InputBegan:Connect(function() lastInput = os.clock() end))
    task.spawn(function()
        local VIM_AFK = game:GetService("VirtualInputManager")
        while isAlive() do
            if antiAFK and os.clock() - lastInput >= 60 then
                VIM_AFK:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                task.wait(0.1)
                VIM_AFK:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                lastInput = os.clock()
            end
            task.wait(1)
        end
    end)
    exploittab:Toggle("Anti AFK", "Presses Space after 60s idle.", function(v)
        antiAFK = v
        notify("Anti AFK", v and "Enabled." or "Disabled.", 3)
    end)
end
do
    local mvfolder = Tabs.visuals:Folder("Metavision (Silent)", "Silent/Metavision.")
    mvfolder:Label("Metavision: Ball Prediction / Trail, Player Highlights, Style + Flow Tags.")
    local mv: { [string]: any } = {
        enabled = false, session = 0,
        speedBoost = false, performance = false, muted = false,
        objects = {}, conns = {}, theme = nil,
    }
    local ALLY   = Color3.fromRGB(55, 68, 255)
    local ENEMY  = Color3.fromRGB(184, 175, 255)
    local BLUE_CS= ColorSequence.new(Color3.new(0.313726, 0.529412, 1))
    local GRAVITY_MV = -196.2
    local styleColors = {
        aiku=Color3.fromRGB(60,255,0), kaiser=Color3.fromRGB(0,255,247),
        barou=Color3.fromRGB(255,0,0), nagi=Color3.fromRGB(255,255,255),
        sae=Color3.fromRGB(238,0,255), donlorenzo=Color3.fromRGB(59,11,71),
        isagi=Color3.fromRGB(0,0,255), nelisagi=Color3.fromRGB(0,0,202),
        rin=Color3.fromRGB(157,0,3), shidou=Color3.fromRGB(234,0,255),
        bachira=Color3.fromRGB(255,234,0), kunigami=Color3.fromRGB(255,139,56),
        chigiri=Color3.fromRGB(255,30,139), gagamaru=Color3.fromRGB(212,226,255),
        yukimiya=Color3.fromRGB(255,161,30), reo=Color3.fromRGB(156,64,175),
        kurona=Color3.fromRGB(206,27,167), hiori=Color3.fromRGB(134,255,255),
        masterylorenzo=Color3.fromRGB(59,11,71),
    }
    local function notifyMV(title, on)
        if Shared.suppressNotifs then return end
        notify(title, on and "Enabled." or "Disabled.", 1)
    end
    local function keep(obj) mv.objects[#mv.objects+1] = obj; return obj end
    local function alive(id) return mv.enabled and mv.session == id end
    local function emitter(parent, props)
        local e = Instance.new("ParticleEmitter"); e.LockedToPart = true
        e.EmissionDirection = Enum.NormalId.Front; e.Color = BLUE_CS
        e.Lifetime = NumberRange.new(1); e.Brightness = 5
        for k,v in pairs(props) do e[k] = v end; e.Parent = parent
    end
    local function addBallParticles(ball)
        local att = Instance.new("Attachment"); att.Name = "EMTAPARTICLESS"
        local bb = Instance.new("BillboardGui"); bb.Name = "BillboardGui"
        bb.Size = UDim2.new(0,50,0,50); bb.StudsOffset = Vector3.new(0,4,0)
        bb.LightInfluence = 0; bb.Parent = att
        local img = Instance.new("ImageLabel"); img.Name = "ImageLabel"
        img.Size = UDim2.new(1,0,1,0); img.BackgroundTransparency = 1
        img.Image = "rbxassetid://11552476728"; img.Parent = bb
        local spread = Vector2.new(360,360)
        emitter(att,{Name="Numbers",Speed=NumberRange.new(1.5,2.5),Texture="rbxassetid://14344866477",
            Transparency=NumberSequence.new(0.65),ZOffset=-1,Size=NumberSequence.new(1,0),
            FlipbookLayout=Enum.ParticleFlipbookLayout.Grid4x4,FlipbookFramerate=NumberRange.new(5),
            FlipbookMode=Enum.ParticleFlipbookMode.Random,FlipbookStartRandom=true,Rate=55,SpreadAngle=spread})
        emitter(att,{Name="Misc",Speed=NumberRange.new(0.05),Rotation=NumberRange.new(-360,360),
            Texture="rbxassetid://14184578409",Transparency=NumberSequence.new(0.6,1),
            Size=NumberSequence.new(0,2.25),Brightness=15,Rate=25})
        emitter(att,{Name="Triangles",Speed=NumberRange.new(3,3.5),Rotation=NumberRange.new(-360,360),
            Texture="rbxassetid://5561954395",ZOffset=-2,Size=NumberSequence.new(0.125,0),Drag=1,Rate=25,SpreadAngle=spread})
        emitter(att,{Name="Specs",Speed=NumberRange.new(3.5,4),Texture="rbxassetid://11720622495",
            ZOffset=-1,Size=NumberSequence.new(0.25,0),Drag=2,Rate=35,RotSpeed=NumberRange.new(-255,255),SpreadAngle=spread})
        emitter(att,{Name="Outer",Speed=NumberRange.new(0.001),Texture="rbxassetid://14761291468",
            Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.33,2),
            NumberSequenceKeypoint.new(0.66,2),NumberSequenceKeypoint.new(1,0)}),
            Lifetime=NumberRange.new(3),Rate=2,RotSpeed=NumberRange.new(155)})
        att.Parent = ball
    end
    local function addBallTrail(ball)
        local a0=Instance.new("Attachment"); a0.Name="EMTATRAIL_A0"; a0.Position=Vector3.new(0,0,0.176); a0.Parent=ball
        local a1=Instance.new("Attachment"); a1.Name="EMTATRAIL_A1"; a1.Position=Vector3.new(0,0,-0.176); a1.Parent=ball
        local trail=Instance.new("Trail"); trail.Name="EMTATRAIL"
        trail.Color=ColorSequence.new(Color3.fromRGB(0,157,255))
        trail.WidthScale=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.7,1),NumberSequenceKeypoint.new(1,0)})
        trail.Attachment0=a0; trail.Attachment1=a1; trail.Lifetime=5; trail.FaceCamera=true
        trail.Transparency=NumberSequence.new(0); trail.Parent=ball
    end
    local function clearBallEffects(onlyParticles)
        local ball = getBall(); if not ball then return end
        local names = onlyParticles and {"EMTAPARTICLESS"} or {"EMTAPARTICLESS","EMTATRAIL","EMTATRAIL_A0","EMTATRAIL_A1"}
        for _, n in ipairs(names) do local o = ball:FindFirstChild(n); if o then o:Destroy() end end
    end
    local PRED_SEGMENTS = 20
    local predPool = {}
    local function hidePrediction()
        for _, line in ipairs(predPool) do line.Transparency = 1 end
    end
    local function drawPrediction(folder)
        local ball = getBall(); local cf = ReplicatedStorage:FindFirstChild("CFBall")
        local vel  = cf and cf:FindFirstChild("velocity"); local spd = cf and cf:FindFirstChild("speed")
        if not (ball and ball:IsA("BasePart") and vel and spd) then hidePrediction(); return end
        if #predPool == 0 or not predPool[1].Parent then
            table.clear(predPool)
            for i = 1, PRED_SEGMENTS do
                local line = Instance.new("Part"); line.Anchored=true; line.CanCollide=false
                line.CanQuery=false; line.CanTouch=false; line.CastShadow=false
                line.Material=Enum.Material.Neon; line.Color=Color3.fromRGB(255,255,255)
                line.Transparency=1; line.Parent=folder
                predPool[i] = line
            end
        end
        local sp = ball.Position; local v = vel.Value * spd.Value
        local prev = sp
        for i = 1, PRED_SEGMENTS do
            local t = i * 0.1
            local nextP = Vector3.new(sp.X+v.X*t, sp.Y+v.Y*t+0.5*GRAVITY_MV*t*t, sp.Z+v.Z*t)
            local line = predPool[i]
            local len = (nextP - prev).Magnitude
            if len > 0 then
                line.Size = Vector3.new(0.1, 0.1, len)
                line.CFrame = CFrame.lookAt(prev, nextP) * CFrame.new(0, 0, -len/2)
                line.Transparency = 0
            else
                line.Transparency = 1
            end
            prev = nextP
        end
    end
    local function label(parent, name, posY, height, text, color)
        local l = Instance.new("TextLabel"); l.Name=name
        l.Position=UDim2.new(0,0,posY,0); l.Size=UDim2.new(1,0,height,0)
        l.BackgroundTransparency=1; l.Font=Enum.Font.SciFi; l.Text=text
        l.TextColor3=color; l.TextScaled=true; l.TextStrokeTransparency=0; l.Parent=parent
        return l
    end
    local function addHighlight(v)
        local hl=Instance.new("Highlight"); hl.Name="EMTA"; hl.Adornee=v
        hl.FillColor=ALLY; hl.OutlineTransparency=1; hl.FillTransparency=0.3; hl.Parent=v
    end
    local function tagCharacter(v)
        local head = v:FindFirstChild("Head"); if not head then return end
        local bb = Instance.new("BillboardGui"); bb.Name="METATITLEE"
        bb.Size=UDim2.new(7,0,7,0); bb.StudsOffset=Vector3.new(0,7,0)
        bb.LightInfluence=0; bb.Parent=head
        label(bb,"Style",0.66,0.33,"",Color3.new(1,0,0))
        label(bb,"Awaken",0.33,0.33,"AWAKENED",Color3.new(0.96,0,1)).Visible=false
        local flowbar=Instance.new("Frame"); flowbar.Name="Flow"
        flowbar.Size=UDim2.new(1,0,0.152,0); flowbar.Position=UDim2.new(0,0,0.152,0); flowbar.Parent=bb
        local fill=Instance.new("Frame"); fill.Name="Fill"; fill.Size=UDim2.new(0,0,1,0)
        fill.BackgroundColor3=Color3.fromRGB(80,76,143); fill.Parent=flowbar
        local ft=label(flowbar,"Text",0,1,"FLOW",Color3.fromRGB(80,76,143)); ft.ZIndex=2
    end
    local function untagCharacter(v)
        local hl=v:FindFirstChild("EMTA"); if hl then hl:Destroy() end
        local head=v:FindFirstChild("Head"); local bb=head and head:FindFirstChild("METATITLEE")
        if bb then bb:Destroy() end
    end
    local function updateTags()
        local chars = Workspace:FindFirstChild("characters"); if not chars then return end
        local rsw   = ReplicatedStorage:FindFirstChild("workspace")
        local awaken= rsw and rsw:FindFirstChild("awaken")
        local myTeam= player.Team and player.Team.Name
        for _, v in ipairs(chars:GetChildren()) do
            local state = v:FindFirstChild("state"); local team = state and state:FindFirstChild("team")
            if team and team.Value ~= "" and v.Name ~= player.Name then
                local head = v:FindFirstChild("Head")
                if head and not head:FindFirstChild("METATITLEE") then pcall(tagCharacter, v) end
                local hl = v:FindFirstChild("EMTA")
                if Shared.teamHighlight then if hl then hl:Destroy() end
                else
                    if not hl then pcall(addHighlight,v); hl=v:FindFirstChild("EMTA") end
                    if hl then hl.FillColor = (team.Value ~= myTeam) and ENEMY or ALLY end
                end
                local bb = head and head:FindFirstChild("METATITLEE")
                if bb then
                    local plr = Players:FindFirstChild(v.Name)
                    local st  = plr and plr:GetAttribute("style")
                    st = st and tostring(st) or ""
                    local styleText = string.upper(st)
                    if bb.Style.Text ~= styleText then
                        bb.Style.Text = styleText; bb.Style.TextColor3 = styleColors[st] or Color3.new(1,0,0)
                    end
                    local flow = state:FindFirstChild("flow")
                    if flow then
                        local size = UDim2.new(math.clamp(flow.Value/100,0,1),0,1,0)
                        if bb.Flow.Fill.Size ~= size then bb.Flow.Fill.Size = size end
                    end
                    local awakened = awaken ~= nil and awaken.Value == v
                    if bb.Awaken.Visible ~= awakened then bb.Awaken.Visible = awakened end
                end
            else untagCharacter(v) end
        end
    end
    local function untagAll()
        local chars = Workspace:FindFirstChild("characters"); if not chars then return end
        for _, v in ipairs(chars:GetChildren()) do untagCharacter(v) end
    end
    local function setMusic()
        if mv.theme then mv.theme.Volume = mv.muted and 0 or 0.7 end
    end
    local function playIntro()
        local gui = Instance.new("ScreenGui"); gui.Name = "MetavisionIntro"
        gui.ResetOnSpawn = false; gui.Parent = player:WaitForChild("PlayerGui")
        local function piece(text, pos, textSize, textPos)
            local img = Instance.new("ImageLabel"); img.BackgroundTransparency = 1
            img.Image = "rbxassetid://114540148256023"; img.Size = UDim2.new(0.13,0,0.28,0)
            img.Position = pos; Instance.new("UIAspectRatioConstraint").Parent = img
            local lbl = Instance.new("TextLabel"); lbl.BackgroundTransparency = 1
            lbl.TextScaled = true; lbl.TextColor3 = Color3.fromRGB(255,255,255)
            lbl.Text = text; lbl.Size = textSize; lbl.Position = textPos; lbl.Parent = img
            img.Parent = gui; return img
        end
        local function tw(obj, t, props) TweenService:Create(obj, TweenInfo.new(t), props):Play() end
        local p1 = piece("AZURE LATCH",UDim2.new(0.564,0,0.303,0), UDim2.new(0.576,0,0.473,0), UDim2.new(0.088,0,0.4,0))
        local p2 = piece("EXPLOITING", UDim2.new(0.314,0,0.303,0), UDim2.new(0.624,0,0.537,0), UDim2.new(0.068,0,0.366,0))
        task.wait(0.5)
        tw(p1,0.7,{Position=UDim2.new(0.505,0,0.387,0)}); tw(p2,0.7,{Position=UDim2.new(0.386,0,0.387,0)})
        task.wait(0.5); tw(p1,0.2,{Rotation=-5}); tw(p2,0.2,{Rotation=5})
        task.wait(0.35)
        tw(p1,0.15,{Position=UDim2.new(0.491,0,0.387,0),Rotation=0})
        tw(p2,0.15,{Position=UDim2.new(0.4,0,0.387,0),Rotation=0})
        task.wait(0.1)
        local sfx=Instance.new("Sound"); sfx.SoundId="rbxassetid://119332409093320"
        sfx.Volume=3; sfx.Parent=SoundService; sfx.TimePosition=0.1; sfx:Play()
        Debris:AddItem(sfx,2); Debris:AddItem(gui,0.6)
    end
    local function enable()
        mv.session += 1; local id = mv.session
        task.spawn(playIntro)
        local head = player.Character and player.Character:FindFirstChild("Head")
        if head then
            local sfx=Instance.new("Sound"); sfx.SoundId="rbxassetid://95790752703314"
            sfx.Volume=3; sfx.Parent=head; sfx:Play(); Debris:AddItem(sfx,8)
        end
        mv.theme = keep(Instance.new("Sound"))
        mv.theme.SoundId="rbxassetid://138139297268843"; mv.theme.Looped=true
        mv.theme.Parent=SoundService; setMusic(); mv.theme:Play()
        local atmo = keep(Instance.new("Atmosphere"))
        atmo.Name="theNewMeta"; atmo.Color=Color3.fromRGB(0,0,0)
        atmo.Offset=1; atmo.Density=0.407; atmo.Glare=0; atmo.Haze=5; atmo.Parent=Lighting
        local predics = keep(Instance.new("Folder")); predics.Name="EMTAPREDICS"; predics.Parent=Workspace
        local beamAtt0=keep(Instance.new("Attachment")); beamAtt0.Position=Vector3.new(0,0.218,0)
        local beamAtt1=keep(Instance.new("Attachment")); beamAtt1.Position=Vector3.new(0,0.218,-1000)
        local beam=keep(Instance.new("Beam"))
        beam.Texture="rbxassetid://7151778302"; beam.TextureMode=Enum.TextureMode.Wrap
        beam.TextureSpeed=1; beam.TextureLength=100; beam.Transparency=NumberSequence.new(0)
        beam.Width0=2; beam.Width1=50; beam.Segments=10; beam.FaceCamera=true
        beam.Attachment0=beamAtt0; beam.Attachment1=beamAtt1; beam.Enabled=false
        mv.conns[#mv.conns+1] = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            local hum = getHumanoid()
            if mv.speedBoost and hum and hum.WalkSpeed == 40 then hum.WalkSpeed = 48 end
            local cam = Workspace.CurrentCamera
            if cam and math.abs(100 - cam.FieldOfView) > 0.05 then
                cam.FieldOfView = cam.FieldOfView + (100 - cam.FieldOfView) * 0.1
            end
            local ball = getBall()
            if ball and (ball ~= mv.trailBall or not ball:FindFirstChild("EMTATRAIL")) then
                mv.trailBall = ball
                if not ball:FindFirstChild("EMTATRAIL") then addBallTrail(ball) end
            end
        end))
        task.spawn(function()
            while alive(id) do
                pcall(function()
                    local root = getRoot()
                    if root and not root:FindFirstChild("MetavisionAura") then
                        local aura=keep(Instance.new("PointLight"))
                        aura.Name="MetavisionAura"; aura.Color=Color3.fromRGB(0,4,255); aura.Parent=root
                    end
                    local holderRoot = nil
                    for _, p in ipairs(Players:GetPlayers()) do
                        local c = p ~= player and p.Character
                        if c and c:FindFirstChild("Ball") and c:FindFirstChild("HumanoidRootPart") then
                            holderRoot = c.HumanoidRootPart; break
                        end
                    end
                    if holderRoot and root then
                        beamAtt0.Parent=holderRoot; beamAtt1.Parent=holderRoot
                        beam.Parent=root; beam.Enabled=true
                    else beam.Enabled=false end
                    local ball = getBall()
                    if ball then
                        local fx = ball:FindFirstChild("EMTAPARTICLESS")
                        if mv.performance then if fx then fx:Destroy() end
                        elseif not fx then addBallParticles(ball)
                        elseif root then
                            fx.BillboardGui.ImageLabel.ImageColor3 =
                                (root.Position - ball.Position).Magnitude < 56
                                and Color3.fromRGB(4,255,0) or Color3.fromRGB(255,255,255)
                        end
                    end
                end)
                task.wait(0.05)
            end
        end)
        task.spawn(function()
            while alive(id) do
                pcall(updateTags)
                task.wait(0.15)
            end
        end)
        task.spawn(function()
            while alive(id) do
                if mv.performance then hidePrediction()
                else pcall(drawPrediction, predics) end
                task.wait(0.1)
            end
        end)
    end
    local function disable()
        mv.session += 1
        for _, c in ipairs(mv.conns) do c:Disconnect() end; mv.conns = {}
        for _, o in ipairs(mv.objects) do pcall(function() o:Destroy() end) end
        mv.objects = {}; mv.theme = nil; mv.trailBall = nil
        table.clear(predPool)
        clearBallEffects(false); untagAll()
        local hum = getHumanoid()
        if hum and hum.WalkSpeed == 48 then hum.WalkSpeed = 40 end
        local cam = Workspace.CurrentCamera; if cam then cam.FieldOfView = 70 end
    end
    local mvToggle = mvfolder:Toggle("Metavision","Ball Prediction, Ball Trail, Highlights, Style / Flow / Awaken Tags.", function(on)
        if on == mv.enabled then return end; mv.enabled = on
        if on then enable() else disable() end; notifyMV("Metavision", on)
    end)
    -- เปิด/ปิด Metavision จากปุ่มลัดหรือปุ่มมือถือ ให้สถานะ toggle ใน UI ตรงกันเสมอ
    function Shared.toggleMetavision()
        if mvToggle and mvToggle.Set then pcall(mvToggle.Set, not mv.enabled) end
    end
    mv.bindKey = nil
    mvfolder:Textbox("Metavision Keybind", "Enter Key (Example: G, B, LeftAlt). Blank Or None Unbinds.", function(v)
        local key = parseKey(v)
        if key == nil then
            notify("Metavision Keybind", "Invalid Key: '" .. tostring(v) .. "'. Bind Was Not Bound.", 3)
            return
        end
        mv.bindKey = key or nil
        notify("Metavision Keybind", key and ("Bind Set To: " .. key.Name .. ".") or "Bind Is Currently Unbound.", 2)
    end)
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or not mv.bindKey or input.KeyCode ~= mv.bindKey then return end
        Shared.toggleMetavision()
    end))
    mvfolder:Toggle("Metavision Speed Boost","Raises WalkSpeed 40 -> 48 while Metavision is on.", function(on)
        mv.speedBoost = on
        local hum = getHumanoid()
        if not on and hum and hum.WalkSpeed == 48 then hum.WalkSpeed = 40 end
        notifyMV("Metavision Speed Boost", on)
    end)
    mvfolder:Toggle("Metavision Performance Mode","Removes particles and prediction lines.", function(on)
        mv.performance = on; if on then clearBallEffects(true) end
        notifyMV("Performance Mode", on)
    end)
    mvfolder:Toggle("Mute Metavision Music","Mutes the Metavision theme.", function(on)
        mv.muted = on; setMusic(); notifyMV("Mute Metavision Music", on)
    end)
end
do
    local VIM_MS = game:GetService("VirtualInputManager")
    local active = { name = nil, toggle = nil }
    local function pressF4()
        pcall(function()
            VIM_MS:SendKeyEvent(true, Enum.KeyCode.F4, false, game)
            task.wait(0.05)
            VIM_MS:SendKeyEvent(false, Enum.KeyCode.F4, false, game)
        end)
    end
    trackConn(UserInputService.InputBegan:Connect(function(input, gp)
        if gp or input.KeyCode ~= Enum.KeyCode.F4 then return end
        if active.name then
            local t = active.toggle; active.name = nil; active.toggle = nil
            if t then pcall(t.Set, false) end
        end
    end))
    local function moveset(folder, label, desc, modKey)
        local t
        t = folder:Toggle(label, desc, function(on)
            if not on then
                if active.name == label then active.name = nil; active.toggle = nil; pressF4() end
                return
            end
            if active.name == label then return end
            if active.name then
                local prev = active.toggle; active.name = nil; active.toggle = nil; pressF4()
                if prev then pcall(prev.Set, false) end
                task.wait(0.2)
            end
            active.name = label; active.toggle = t
            local fn = INLINE_MODULES[modKey]
            local ok, err = pcall(function()
                assert(type(fn) == "function", "missing inline module " .. tostring(modKey))
                fn()
            end)
            if not ok then
                active.name = nil; active.toggle = nil
                pressF4()
                if t then pcall(t.Set, false) end
                notify("Moveset Error", "Failed To Load " .. label .. ".", 3)
                warn("[Nexara Movesets] " .. label .. ": " .. tostring(err))
            end
        end, true)
    end
    local movesets = Tabs.fun:Folder("Movesets", "Movesets/Movesets.")
    movesets:Label("Movesets (Set 1), Recommend Using In Normal Servers.")
    moveset(movesets, "Goku Moveset (Req. Isagi)", "Toggle To Enable / Disable.", "moveset_goku")
    moveset(movesets, "Aizen Moveset (Req. Isagi)", "Toggle To Enable / Disable.", "moveset_aizen")
    moveset(movesets, "Loki Moveset (V2) (Req. Isagi)", "Toggle To Enable / Disable. Rejoin to fix Isagi music.", "moveset_loki")
    moveset(movesets, "Ronaldo Moveset (V3) (Req. Shidou)", "Toggle To Enable / Disable.", "moveset_ronaldo")
    movesets:Label("Movesets (Set 2)")
    moveset(movesets, "Gojo Moveset (Req. Isagi)", "Toggle To Enable / Disable.", "moveset_gojo")
    moveset(movesets, "Hugo Moveset (Early Access) (Req. Kunigami)", "Toggle To Enable / Disable. Rejoin to fix Kunigami music.", "moveset_hugo")
    moveset(movesets, "Naoya Moveset (Req. Sae)", "Toggle To Enable / Disable.", "moveset_naoya")
end

win:LoadConfig()
Lang.attach()
notify("Nexara", "Loaded · Azure Latch", 3)
