local Players = game:GetService("Players")

local TweenService = game:GetService("TweenService")

local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer

local char = plr.Character or plr.CharacterAdded:Wait()

local hum = char:WaitForChild("Humanoid")

local head = char:WaitForChild("Head")

local root = char:WaitForChild("HumanoidRootPart")

local cam = workspace.CurrentCamera

cam.CameraType = Enum.CameraType.Scriptable

local camConn = RunService.RenderStepped:Connect(function()

	local lv = root.CFrame.LookVector

	local pos = root.Position + lv * 15 + Vector3.new(0, 10, 0)

	local focus = root.Position + Vector3.new(0, 17, 0)

	cam.CFrame = CFrame.new(pos, focus)

end)

root.CFrame = root.CFrame * CFrame.new(0, 50, 0)

task.delay(0.1, function()

	root.Anchored = true

	local bomb = Instance.new("Part")

	bomb.Shape = Enum.PartType.Ball

	bomb.Material = Enum.Material.Neon

	bomb.Color = Color3.fromRGB(0, 170, 255)

	bomb.Anchored = true

	bomb.CanCollide = false

	bomb.Massless = true

	bomb.Size = Vector3.new(6, 6, 6)

	bomb.Position = head.Position + Vector3.new(0, 40, 0) + root.CFrame.RightVector * 2

	bomb.Name = "SpiritBomb"

	bomb.Parent = workspace

	local glow = Instance.new("PointLight")

	glow.Color = bomb.Color

	glow.Range = 32

	glow.Brightness = 3

	glow.Parent = bomb

	TweenService:Create(bomb, TweenInfo.new(3.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {

		Size = Vector3.new(40, 40, 40)

	}):Play()

	local s3 = Instance.new("Sound")

	s3.SoundId = "rbxassetid://127513429598624"

	s3.Volume = 1

	s3.PlayOnRemove = true

	s3.Parent = head

	s3:Destroy()

	local anim1 = Instance.new("Animation")

	anim1.AnimationId = "rbxassetid://117450941786281"

	local track1 = hum:LoadAnimation(anim1)

	track1:Play()

	track1:AdjustSpeed(0.22)

	local dur = 1 / 0.22

	local capture = dur - 0.05

	local savedPos, savedLook

	task.delay(capture, function()

		savedPos = head.Position

		savedLook = root.CFrame.LookVector

	end)

	task.delay(dur, function()

		task.wait(0.3)

		track1:Stop()

		if camConn then camConn:Disconnect() end

		if savedPos and savedLook then

			local newPos = savedPos + Vector3.new(0, 5, 0)

			head.CFrame = CFrame.new(newPos, newPos + savedLook)

			task.delay(1, function() head.Anchored = false end)

		end

		local target = head.Position + Vector3.new(0, 10, 0) + savedLook * 10

		TweenService:Create(bomb, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {

			Position = target

		}):Play()

		local s = Instance.new("Sound")

		s.SoundId = "rbxassetid://120644269674150"

		s.Volume = 5

		s.PlayOnRemove = true

		s.Parent = head

		s:Destroy()

		local anim2 = Instance.new("Animation")

		anim2.AnimationId = "rbxassetid://204295235"

		local track2 = hum:LoadAnimation(anim2)

		track2:Play()

		task.delay(0, function()

			local gui = Instance.new("ScreenGui")

			gui.IgnoreGuiInset = true

			gui.ResetOnSpawn = false

			gui.Parent = plr:WaitForChild("PlayerGui")

			local flash = Instance.new("Frame")

			flash.Size = UDim2.new(1, 0, 1, 0)

			flash.BackgroundColor3 = Color3.new(1, 1, 1)

			flash.BackgroundTransparency = 1

			flash.BorderSizePixel = 0

			flash.Parent = gui

			TweenService:Create(flash, TweenInfo.new(0.4), {BackgroundTransparency = 0}):Play()

			task.delay(2, function()

				TweenService:Create(flash, TweenInfo.new(3), {BackgroundTransparency = 1}):Play()

				task.delay(1, function() gui:Destroy() end)

			end)

		end)

		root.Anchored = false

		track2:Stop()

		task.delay(0, function()

			TweenService:Create(bomb, TweenInfo.new(5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {

				Size = Vector3.new(200, 200, 200),

				Transparency = 1

			}):Play()

			TweenService:Create(glow, TweenInfo.new(5), {

				Brightness = 0,

				Range = 0

			}):Play()

			task.wait()

			if bomb and bomb.Parent then bomb:Destroy() end

			cam.CameraType = Enum.CameraType.Custom

		end)

	end)

end)
