local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local Hum = Char:WaitForChild("Humanoid")

-- Создание GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "H4XGUI"
ScreenGui.ResetOnSpawn = false

-- Иконка
local Icon = Instance.new("ImageButton", ScreenGui)
Icon.Name = "Icon"
Icon.Size = UDim2.new(0, 60, 0, 60)
Icon.Position = UDim2.new(0, 100, 0, 100)
Icon.BackgroundTransparency = 1
Icon.Image = "https://i.ibb.co/9ykzGDd/bachiro.png" -- Бачиро
Icon.Visible = true
Icon.Active = true
Icon.Draggable = true

-- Меню
local Frame = Instance.new("Frame", ScreenGui)
Frame.Name = "Menu"
Frame.Size = UDim2.new(0, 300, 0, 400)
Frame.Position = UDim2.new(0, 100, 0, 100)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Visible = false
Frame.Active = true
Frame.Draggable = true

-- Заголовок
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Text = "H4X Menu"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextScaled = true
Title.Font = Enum.Font.SourceSansBold

-- Функция кнопок
local function CreateToggle(name, parent, callback)
	local button = Instance.new("TextButton", parent)
	button.Size = UDim2.new(1, -20, 0, 30)
	button.Position = UDim2.new(0, 10, 0, #parent:GetChildren()*35)
	button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	button.Text = name
	button.TextColor3 = Color3.new(1, 0, 0)
	button.Font = Enum.Font.SourceSans
	button.TextScaled = true
	local on = false
	button.MouseButton1Click:Connect(function()
		on = not on
		button.TextColor3 = on and Color3.new(0,1,0) or Color3.new(1,0,0)
		callback(on)
	end)
end

-- SPEED
local SpeedBox = Instance.new("TextBox", Frame)
SpeedBox.PlaceholderText = "Speed (default 16)"
SpeedBox.Size = UDim2.new(0.9, 0, 0, 30)
SpeedBox.Position = UDim2.new(0.05, 0, 0, 50)
SpeedBox.Text = "16"
SpeedBox.TextScaled = true
SpeedBox.Font = Enum.Font.SourceSans
SpeedBox.TextColor3 = Color3.new(1, 1, 1)
SpeedBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

-- JUMP
local JumpBox = Instance.new("TextBox", Frame)
JumpBox.PlaceholderText = "JumpPower (default 50)"
JumpBox.Size = UDim2.new(0.9, 0, 0, 30)
JumpBox.Position = UDim2.new(0.05, 0, 0, 90)
JumpBox.Text = "50"
JumpBox.TextScaled = true
JumpBox.Font = Enum.Font.SourceSans
JumpBox.TextColor3 = Color3.new(1, 1, 1)
JumpBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

-- Обновление параметров
SpeedBox.FocusLost:Connect(function()
	local val = tonumber(SpeedBox.Text)
	if val then Hum.WalkSpeed = val end
end)

JumpBox.FocusLost:Connect(function()
	local val = tonumber(JumpBox.Text)
	if val then Hum.JumpPower = val end
end)

-- Мультиджамп
local jumps = 0
local maxJumps = 5
LP.CharacterAdded:Connect(function(c)
	Hum = c:WaitForChild("Humanoid")
end)
UIS.JumpRequest:Connect(function()
	if Hum and Hum:GetState() ~= Enum.HumanoidStateType.Seated then
		if Hum.FloorMaterial == Enum.Material.Air and jumps < maxJumps then
			Hum:ChangeState(Enum.HumanoidStateType.Jumping)
			jumps += 1
		elseif Hum.FloorMaterial ~= Enum.Material.Air then
			jumps = 0
		end
	end
end)

-- INVISIBILITY
CreateToggle("Invisibility", Frame, function(on)
	if on then
		for _,v in pairs(Char:GetDescendants()) do
			if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
				v.Transparency = 1
			end
		end
	else
		for _,v in pairs(Char:GetDescendants()) do
			if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
				v.Transparency = 0
			end
		end
	end
end)

-- NOCLIP (из H4XSCRIPTS)
CreateToggle("Noclip", Frame, function(on)
	if on then
		game:GetService("RunService").Stepped:Connect(function()
			if on and Char then
				for _, v in pairs(Char:GetDescendants()) do
					if v:IsA("BasePart") and v.CanCollide then
						v.CanCollide = false
					end
				end
			end
		end)
	end
end)

-- ESP
local function CreateESP()
	for _, p in pairs(Players:GetPlayers()) do
		if p ~= LP and not p.Character:FindFirstChild("H4X_ESP") then
			local billboard = Instance.new("BillboardGui", p.Character)
			billboard.Name = "H4X_ESP"
			billboard.Size = UDim2.new(0, 200, 0, 50)
			billboard.AlwaysOnTop = true
			local txt = Instance.new("TextLabel", billboard)
			txt.Size = UDim2.new(1, 0, 1, 0)
			txt.BackgroundTransparency = 1
			txt.TextColor3 = Color3.new(1, 1, 1)
			txt.TextScaled = true
			txt.Font = Enum.Font.SourceSansBold
			game:GetService("RunService").RenderStepped:Connect(function()
				if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
					local dist = math.floor((LP.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude)
					local hp = p.Character:FindFirstChildOfClass("Humanoid") and math.floor(p.Character:FindFirstChildOfClass("Humanoid").Health) or "?"
					txt.Text = p.Name.." | "..hp.." HP | "..dist.."m"
				end
			end)
		end
	end
end

CreateToggle("ESP", Frame, function(on)
	if on then
		CreateESP()
	end
end)

-- Открыть меню
Icon.MouseButton1Click:Connect(function()
	Frame.Visible = true
	Icon.Visible = false
end)

-- Закрыть меню (двойной тап)
Frame.MouseButton2Click:Connect(function()
	Frame.Visible = false
	Icon.Visible = true
end)
