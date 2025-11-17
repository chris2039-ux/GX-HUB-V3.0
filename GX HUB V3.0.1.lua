-- GX HUB - GX Studios V2.1 UNIFICADO
-- LocalScript meant for StarterPlayerScripts (runs in LocalPlayer context)
-- Combines V2.0 loading screen and V2.1 improved functionality (Fly, Noclip, Speed).

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService") -- Added TweenService for potential future use

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
-- =============== Configuración de Sonido ===============
local CLICK_SOUND_ID = "rbxassetid://1412830636" -- ID del Sonido de Clic (¡Reemplaza con tu ID preferido!)

-- ================================== 1. UI SETUP: LOADING & MAIN ==================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GX_HUB_ScreenGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true -- <--- ¡Esta es la línea clave!
-- --- V2.0 LOADING FRAME ---
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Name = "LoadingFrame"
LoadingFrame.Size = UDim2.new(1,0,1,0)
LoadingFrame.Position = UDim2.new(0,0,0,0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.ZIndex = 100 
LoadingFrame.Parent = ScreenGui

local LoadingText = Instance.new("TextLabel")
LoadingText.Name = "LoadingText"
LoadingText.Size = UDim2.new(1,0,0.15,0)
LoadingText.Position = UDim2.new(0,0,0.38,0)
LoadingText.BackgroundTransparency = 1
LoadingText.Font = Enum.Font.Arcade
LoadingText.Text = "Cargando GX HUB..."
LoadingText.TextScaled = true
LoadingText.TextColor3 = Color3.fromRGB(255,255,255)
LoadingText.Parent = LoadingFrame

local ProgressBG = Instance.new("Frame")
ProgressBG.Name = "ProgressBarBG"
ProgressBG.Size = UDim2.new(0.6,0,0.05,0)
ProgressBG.Position = UDim2.new(0.2,0,0.6,0)
ProgressBG.AnchorPoint = Vector2.new(0,0)
ProgressBG.BackgroundColor3 = Color3.fromRGB(50,50,50)
ProgressBG.BorderSizePixel = 0
ProgressBG.Parent = LoadingFrame
Instance.new("UICorner", ProgressBG).CornerRadius = UDim.new(0.5,0) 

local ProgressBar = Instance.new("Frame")
ProgressBar.Name = "ProgressBar"
ProgressBar.Size = UDim2.new(0,0,1,0)
ProgressBar.Position = UDim2.new(0,0,0,0)
ProgressBar.BackgroundColor3 = Color3.fromRGB(0,170,255)
ProgressBar.BorderSizePixel = 0
ProgressBar.Parent = ProgressBG
Instance.new("UICorner", ProgressBar).CornerRadius = UDim.new(0.5,0)

local PercentLabel = Instance.new("TextLabel")
PercentLabel.Name = "PercentLabel"
PercentLabel.Size = UDim2.new(0.2,0,0.06,0)
PercentLabel.Position = UDim2.new(0.4,0,0.66,0)
PercentLabel.BackgroundTransparency = 1
PercentLabel.Font = Enum.Font.Arcade
PercentLabel.Text = "0%"
PercentLabel.TextScaled = true
PercentLabel.TextColor3 = Color3.new(1,1,1)
PercentLabel.Parent = LoadingFrame

-- --- V2.1 MAIN MENU FRAME ---
local Frame = Instance.new("Frame")
Frame.Name = "Frame"
Frame.Parent = ScreenGui
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
-- Posición central fija
Frame.Position = UDim2.new(0.5, 0, 0.50, 0)
-- **CAMBIOS CLAVE: Ancho 280px, Altura 380px**
Frame.Size = UDim2.new(0, 280, 0, 380) -- Aún más pequeño y compacto
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.BackgroundTransparency = 0.05
Frame.BorderSizePixel = 0
Frame.Visible = false
Frame.ZIndex = 5

local UICorner = Instance.new("UICorner", Frame)
UICorner.CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, -20, 0, 35) -- Título un poco más pequeño
Title.Position = UDim2.new(0, 10, 0, 8)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.Arcade
Title.Text = "GX HUB"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextScaled = true

-- Buttons container 
local ButtonsFrame = Instance.new("Frame", Frame)
ButtonsFrame.Name = "ButtonsFrame"
-- Altura ajustada para 6 botones con un espaciado muy ajustado
ButtonsFrame.Size = UDim2.new(1, -20, 0, 270) -- Altura necesaria
ButtonsFrame.Position = UDim2.new(0, 10, 0, 50) -- Posicionado debajo del título (35px + 15px de margen)
ButtonsFrame.BackgroundTransparency = 1

-- Helper to make a button (Forced Text Size, TextScaled=false)
local function makeButton(name, parent, y, text)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Parent = parent
	btn.AnchorPoint = Vector2.new(0.5,0)
	-- Posiciones Y fijas y muy ajustadas (45px de separación entre inicios de botón)
	btn.Position = UDim2.new(0.5, 0, 0, y) 
	btn.Size = UDim2.new(0.92,0,0,40) -- Altura de botón más pequeña (40px)
	btn.BackgroundColor3 = Color3.fromRGB(180,40,40)
	btn.TextColor3 = Color3.fromRGB(0,0,0)
	btn.Font = Enum.Font.Arcade
	btn.AutoButtonColor = true

	btn.TextScaled = false
	btn.TextSize = 18 -- Texto aún más pequeño

	btn.TextWrapped = true
	btn.Text = text
	local cr = Instance.new("UICorner", btn)
	cr.CornerRadius = UDim.new(0,8)
	return btn
end

-- Botones: Espaciado ajustado (45px entre inicios de botón)
local flyBtn = makeButton("FlyBtn", ButtonsFrame, 0, "Fly: OFF")
local invisBtn = makeButton("InvisBtn", ButtonsFrame, 45, "Invisible: OFF")
local noclipBtn = makeButton("NoclipBtn", ButtonsFrame, 90, "Noclip: OFF")
local speedBtn = makeButton("SpeedBtn", ButtonsFrame, 135, "Speed: 16")

-- Botones adicionales de velocidad
local speedUpBtn = makeButton("SpeedUp", ButtonsFrame, 180, "Speed +")
local speedDownBtn = makeButton("SpeedDown", ButtonsFrame, 225, "Speed -") -- Última posición Y: 225

-- Pie de página
local BottomLabel = Instance.new("TextLabel", Frame)
BottomLabel.AnchorPoint = Vector2.new(0,0)
BottomLabel.Position = UDim2.new(0.02,0,0.91,0) -- Posición ajustada a la nueva altura
BottomLabel.BackgroundTransparency = 1
BottomLabel.Size = UDim2.new(0.5,0,0.08,0)
BottomLabel.Font = Enum.Font.Arcade
BottomLabel.Text = "GX STUDIOS"
BottomLabel.TextColor3 = Color3.fromRGB(255,255,255)
BottomLabel.TextSize = 14 -- Texto de pie de página más pequeño

local versionLabel = Instance.new("TextLabel", Frame)
versionLabel.AnchorPoint = Vector2.new(1,0)
versionLabel.Position = UDim2.new(0.98,0,0.91,0) -- Posición ajustada a la nueva altura
versionLabel.BackgroundTransparency = 1
versionLabel.Size = UDim2.new(0.3,0,0.08,0)
versionLabel.Font = Enum.Font.Arcade
versionLabel.Text = "V4.8" -- Nueva versión
versionLabel.TextColor3 = Color3.fromRGB(255,255,255)
versionLabel.TextSize = 14 -- Texto de pie de página más pequeño

-- Botón de cierre: 35x35 (aún más pequeño)
local closeBtn = Instance.new("TextButton", Frame)
closeBtn.AnchorPoint = Vector2.new(1,0)
closeBtn.Position = UDim2.new(1, -8, 0, 8) -- Más cerca de la esquina
closeBtn.Size = UDim2.new(0,35,0,35) 
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.Arcade
closeBtn.TextScaled = false
closeBtn.TextSize = 22 -- Texto más pequeño
closeBtn.TextColor3 = Color3.fromRGB(255,80,80)
closeBtn.BackgroundTransparency = 1


-- Open floating button (draggable, GX logo - CIRCULAR)
local openBtn = Instance.new("TextButton", ScreenGui)
openBtn.Name = "OpenButton"
openBtn.AnchorPoint = Vector2.new(0.5,0.5)
openBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
openBtn.BorderSizePixel = 0
openBtn.Size = UDim2.new(0, 70, 0, 70) 
openBtn.Position = UDim2.new(0, 50, 0.5, 0)
openBtn.Font = Enum.Font.Arcade
openBtn.Text = "GX"
openBtn.TextColor3 = Color3.fromRGB(255,255,255)

-- INICIO DE CORRECCIONES DEL LOGO
openBtn.TextScaled = false -- CLAVE: Desactivamos TextScaled para control manual
openBtn.TextSize = 30 -- Nuevo tamaño forzado y más grande
-- FIN DE CORRECCIONES DEL LOGO

local openCorner = Instance.new("UICorner", openBtn)
openCorner.CornerRadius = UDim.new(1,0) -- 1 scale corner radius garantiza el círculo
local openStroke = Instance.new("UIStroke", openBtn)
openStroke.Thickness = 3 -- AUMENTADO: Hacemos el borde más grueso para que sea más visible
-- Ensure OpenButton UIStroke exists and will be animated
local openStroke = Instance.new("UIStroke")
openStroke.Thickness = 4
openStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
openStroke.Parent = OpenButton

-- Rainbow stroke on Main Frame
local frameStroke = Instance.new("UIStroke", Frame)
frameStroke.Thickness = 3
-- ================================== 2. LOADING SCREEN LOGIC (V2.0) ==================================

-- Start with the main UI hidden
Frame.Visible = false
openBtn.Visible = false 

task.spawn(function()
	-- Wait for game to be loaded (safeguard)
	repeat task.wait() until game:IsLoaded()

	-- Simulate progress from 0 to 100
	for i=0,100 do
		PercentLabel.Text = tostring(i).."%"
		ProgressBar.Size = UDim2.new(i/100,0,1,0)
		task.wait(0.015) -- Slightly faster loading feel
	end

	-- small pause then fade out
	task.wait(0.25)

	-- Fade out effect
	for t=0,1,0.05 do
		LoadingFrame.BackgroundTransparency = t
		LoadingText.TextTransparency = t
		PercentLabel.TextTransparency = t
		ProgressBG.BackgroundTransparency = t
		ProgressBar.BackgroundTransparency = t
		task.wait(0.02)
	end

	-- Cleanup and show the main UI elements
	LoadingFrame:Destroy()
	openBtn.Visible = true 
end)

-- ================================== 3. FUNCTIONALITY & INTERACTIONS (V2.1 Core) ==================================

-- --- State and Character setup ---
local targetSpeed = 16
local speedStep = 8
local maxSpeed = 300
local minSpeed = 8

local humanoid = nil
local function updateHumanoidRef()
	local char = player.Character
	if char then humanoid = char:FindFirstChildOfClass("Humanoid") end
end
updateHumanoidRef()
player.CharacterAdded:Connect(function(char)
	updateHumanoidRef()
	-- Re-apply features on respawn if desired (e.g., if noclip was on, turn it back on)
end)

-- --- Smooth WalkSpeed system (V2.1) ---
RunService.Heartbeat:Connect(function(dt)
	if humanoid and humanoid.Parent then
		local current = humanoid.WalkSpeed or 16
		local diff = (targetSpeed - current) * math.clamp(10 * dt, 0, 1)
		humanoid.WalkSpeed = current + diff
	end
end)

local function updateSpeedLabel()
	speedBtn.Text = string.format("Speed: %d", math.floor(targetSpeed+0.5))
end

speedUpBtn.MouseButton1Click:Connect(function()
	targetSpeed = math.min(maxSpeed, targetSpeed + speedStep)
	updateSpeedLabel()
end)
speedDownBtn.MouseButton1Click:Connect(function()
	targetSpeed = math.max(minSpeed, targetSpeed - speedStep)
	updateSpeedLabel()
end)

-- --- Improved invisibility (V2.1: LocalTransparencyModifier) ---
local invisOn = false
local invisStored = {} 
local function setLocalInvisible(state)
	local char = player.Character
	if not char then return end
	if state then
		invisStored = {}
		for _,part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				invisStored[part] = part.LocalTransparencyModifier
				part.LocalTransparencyModifier = 1
			elseif part:IsA("Decal") or part:IsA("Texture") then
				pcall(function() part.Transparency = 1 end)
			end
		end
	else
		for part,old in pairs(invisStored) do
			if part and part.Parent then
				pcall(function() part.LocalTransparencyModifier = old end)
			end
		end
		invisStored = {}
		local char2 = player.Character
		if char2 then
			for _,part in ipairs(char2:GetDescendants()) do
				if part:IsA("Decal") or part:IsA("Texture") then
					pcall(function() part.Transparency = 0 end)
				end
			end
		end
	end
end

invisBtn.MouseButton1Click:Connect(function()
	invisOn = not invisOn
	setLocalInvisible(invisOn)
	if invisOn then
		invisBtn.Text = "Invisible: ON"
		invisBtn.BackgroundColor3 = Color3.fromRGB(80,200,80)
	else
		invisBtn.Text = "Invisible: OFF"
		invisBtn.BackgroundColor3 = Color3.fromRGB(180,40,40)
	end
end)

-- --- Improved noclip (V2.1: Local CanCollide toggle) ---
local noclipOn = false
local noclipStored = {}
local function setNoclip(state)
	local char = player.Character
	if not char then return end
	if state then
		noclipStored = {}
		for _,part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				noclipStored[part] = part.CanCollide
				part.CanCollide = false
			end
		end
	else
		for part,old in pairs(noclipStored) do
			if part and part.Parent then
				pcall(function() part.CanCollide = old end)
			end
		end
		noclipStored = {}
	end
end

noclipBtn.MouseButton1Click:Connect(function()
	noclipOn = not noclipOn
	setNoclip(noclipOn)
	if noclipOn then
		noclipBtn.Text = "Noclip: ON"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(80,200,80)
	else
		noclipBtn.Text = "Noclip: OFF"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(180,40,40)
	end
end)

-- --- Improved fly (V2.1: Ascend/Descend/Turbo) ---
local flying = false
local flyBV, flyBG, flyConn
local flyAccel = 400 
local flyMaxSpeed = 300 
local flyCurrentSpeed = 0
local flySpeedMultiplier = 1
local ascendSpeed = 120

local function startFly()
	if flying then return end
	local char = player.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	flying = true
	flyCurrentSpeed = 0

	-- BodyGyro to control orientation
	flyBG = Instance.new("BodyGyro")
	flyBG.MaxTorque = Vector3.new(9e9,9e9,9e9)
	flyBG.P = 9e4
	flyBG.Parent = hrp

	-- BodyVelocity to control movement
	flyBV = Instance.new("BodyVelocity")
	flyBV.MaxForce = Vector3.new(9e9,9e9,9e9)
	flyBV.Parent = hrp

	flyConn = RunService.Heartbeat:Connect(function(dt)
		if not flying or not hrp or not hrp.Parent then stopFly() return end

		local cam = workspace.CurrentCamera
		local look = cam.CFrame.LookVector
		local right = cam.CFrame.RightVector

		local move = Vector3.new(0,0,0)
		if UIS:IsKeyDown(Enum.KeyCode.W) then move = move + look end
		if UIS:IsKeyDown(Enum.KeyCode.S) then move = move - look end
		if UIS:IsKeyDown(Enum.KeyCode.A) then move = move - right end
		if UIS:IsKeyDown(Enum.KeyCode.D) then move = move + right end

		local vertical = 0
		if UIS:IsKeyDown(Enum.KeyCode.Space) then vertical = ascendSpeed end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then vertical = -ascendSpeed end

		local wantSpeed = flyMaxSpeed * flySpeedMultiplier
		if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then wantSpeed = wantSpeed * 2.0 end -- Turbo

		local inputMagnitude = math.clamp(move.Magnitude, 0, 1)
		local target = inputMagnitude * wantSpeed
		flyCurrentSpeed = flyCurrentSpeed + (target - flyCurrentSpeed) * math.clamp(flyAccel * dt, 0, 1)

		local velocity = Vector3.new(0, vertical, 0)
		if move.Magnitude > 0 then
			velocity = move.Unit * flyCurrentSpeed + Vector3.new(0, vertical, 0)
		end

		flyBG.CFrame = cam.CFrame
		flyBV.Velocity = velocity
	end)
end

function stopFly()
	flying = false
	if flyConn then flyConn:Disconnect(); flyConn = nil end
	if flyBG then flyBG:Destroy(); flyBG = nil end
	if flyBV then flyBV:Destroy(); flyBV = nil end
end

flyBtn.MouseButton1Click:Connect(function()
	if flying then
		stopFly()
		flyBtn.Text = "Fly: OFF"
		flyBtn.BackgroundColor3 = Color3.fromRGB(180,40,40)
	else
		startFly()
		flyBtn.Text = "Fly: ON"
		flyBtn.BackgroundColor3 = Color3.fromRGB(80,200,80)
	end
end)

-- --- Open/Close behavior ---
local function openGUI()
	Frame.Visible = true
	openBtn.Visible = false
end
local function closeGUI()
	Frame.Visible = false
	openBtn.Visible = true
end
openBtn.MouseButton1Click:Connect(openGUI)
closeBtn.MouseButton1Click:Connect(closeGUI)

-- --- Draggable open button (V2.1) ---
do
	local dragging = false
	local dragStart, startPos

	openBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = openBtn.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)

	openBtn.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if dragging and dragStart and startPos then
				local delta = input.Position - dragStart
				openBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end
	end)
end

-- --- Rainbow animations for strokes (V2.1) ---
task.spawn(function()
	local h = 0
	while true do
		h = h + 0.004
		if h >= 1 then h = h - 1 end
		frameStroke.Color = Color3.fromHSV(h,1,1)
		openStroke.Color = Color3.fromHSV((h+0.5)%1,1,1)
		RunService.Heartbeat:Wait()
	end
end)

-- --- Keybinds (V2.1) ---
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.F4 then
		if Frame.Visible then closeGUI() else openGUI() end
	elseif input.KeyCode == Enum.KeyCode.K then
		speedUpBtn:Activate()
	elseif input.KeyCode == Enum.KeyCode.J then
		speedDownBtn:Activate()
	elseif input.KeyCode == Enum.KeyCode.V then
		invisBtn:Activate()
	elseif input.KeyCode == Enum.KeyCode.N then
		noclipBtn:Activate()
	elseif input.KeyCode == Enum.KeyCode.B then
		flyBtn:Activate()
	end
end)

-- Initial display update
updateSpeedLabel()

-- Ensure cleanup on player respawn/destruction
ScreenGui.AncestryChanged:Connect(function(_, parent)
	if not parent then
		stopFly()
	end
end)	
