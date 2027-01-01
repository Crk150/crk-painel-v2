--// CRK PAINEL V2 - VERSÃO CORRIGIDA v2
-- v2: + aba FARM: opção "Reveal Anomal" (ativável/desativável, com limpeza ao desligar)
--     + senha protegida por hash SHA-256 com sal; bloqueio após 5 tentativas erradas
-- Principais correções:
--  1. condição do keybind (if box.Text = "") que impedia o script inteiro de compilar
--  2. keybinds funcionam mesmo com a caixa de teclas escondida
--  3. X-Ray sem mexer em CanCollide (o originar derrubava o jogador pelo chão)
--  4. Anti Lag reversível (não destrói mais a Sky; guarda e restaura as propriedades)
--  5. Noclip restaura a colisão ao desligar
--  6. Loop único de RGB em vez de uma coroutine por objeto
--  7. Aimbot com intervalo (0.05s) e suavização; ignora modelos não-Model
--  8. Speed/Jump só são forçados quando o toggle está ligado (não sobrescreve o jogo)
--  9. Erros de load aparecem como [ERRO] em vez de [LOADED]
-- 10. settings() protegido por pcall e gethui() usado quando disponível

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

-- Variáveis de memória
local gameDefaultSpeed = 16
local gameDefaultJump = 50

local isNoclipActive = false
local isNpcAimbotActive = false
local isSpin = false

-- Tabelas para keybinds de PC
local allKeybindBoxes = {}
local keybindActions = {}
local FloatIconRef = nil

--// SENHA: guardada como hash SHA-256 com sal (a senha não fica em texto puro no arquivo)
local PASSWORD_SALT = "crk-painel-v2|"
local PASSWORD_HASH = "4d5391d1592550304eda3e78c22752442319903f2d3c9ef170397b4a03adfadc"
local MAX_LOGIN_ATTEMPTS = 5
local LOGIN_LOCK_SECONDS = 30
local loginAttempts = 0
local lockedUntil = 0

--// SHA-256 em Lua puro (usa bit32, disponível no Luau)
local function sha256hex(message)
	local bit = bit32

	local function rrotate(x, n)
		return bit.bor(bit.rshift(x, n), bit.lshift(x, 32 - n))
	end

	local K = {
		0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
		0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
		0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
		0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
		0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
		0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
		0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
		0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
	}

	local bytes = {}
	for i = 1, #message do
		bytes[i] = message:byte(i)
	end
	local bitlen = #bytes * 8
	bytes[#bytes + 1] = 0x80
	while (#bytes % 64) ~= 56 do
		bytes[#bytes + 1] = 0
	end
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 16777216), 0xff)
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 65536), 0xff)
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 256), 0xff)
	bytes[#bytes + 1] = bit.band(bitlen, 0xff)

	local h0, h1, h2, h3 = 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a
	local h4, h5, h6, h7 = 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19

	local w = {}
	for chunk = 1, #bytes, 64 do
		for i = 0, 15 do
			local j = chunk + i * 4
			w[i] = bit.bor(
				bit.lshift(bytes[j], 24),
				bit.bor(bit.lshift(bytes[j + 1], 16), bit.bor(bit.lshift(bytes[j + 2], 8), bytes[j + 3]))
			)
		end
		for i = 16, 63 do
			local s0 = bit.bxor(rrotate(w[i - 15], 7), bit.bxor(rrotate(w[i - 15], 18), bit.rshift(w[i - 15], 3)))
			local s1 = bit.bxor(rrotate(w[i - 2], 17), bit.bxor(rrotate(w[i - 2], 19), bit.rshift(w[i - 2], 10)))
			w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
		end

		local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7

		for i = 0, 63 do
			local S1 = bit.bxor(rrotate(e, 6), bit.bxor(rrotate(e, 11), rrotate(e, 25)))
			local ch = bit.bxor(bit.band(e, f), bit.band(bit.bnot(e), g))
			local temp1 = (h + S1 + ch + K[i + 1] + w[i]) % 4294967296
			local S0 = bit.bxor(rrotate(a, 2), bit.bxor(rrotate(a, 13), rrotate(a, 22)))
			local maj = bit.bxor(bit.bxor(bit.band(a, b), bit.band(a, c)), bit.band(b, c))
			local temp2 = (S0 + maj) % 4294967296

			h = g
			g = f
			f = e
			e = (d + temp1) % 4294967296
			d = c
			c = b
			b = a
			a = (temp1 + temp2) % 4294967296
		end

		h0 = (h0 + a) % 4294967296
		h1 = (h1 + b) % 4294967296
		h2 = (h2 + c) % 4294967296
		h3 = (h3 + d) % 4294967296
		h4 = (h4 + e) % 4294967296
		h5 = (h5 + f) % 4294967296
		h6 = (h6 + g) % 4294967296
		h7 = (h7 + h) % 4294967296
	end

	local function hex32(v)
		return string.format("%08x", v)
	end
	return hex32(h0) .. hex32(h1) .. hex32(h2) .. hex32(h3)
		.. hex32(h4) .. hex32(h5) .. hex32(h6) .. hex32(h7)
end

--// ONDE COLOCAR A GUI (gethui esconde a GUI de scripts do jogo; cai para CoreGui se não existir)
local GuiParent
do
	local hui
	if gethui then
		local ok, res = pcall(gethui)
		if ok then hui = res end
	end
	GuiParent = hui or game:GetService("CoreGui")
end

--// REMOVER GUI ANTIGA
for _, gui in ipairs(GuiParent:GetChildren()) do
	if gui.Name == "CRK_PAINEL_V2" then
		gui:Destroy()
	end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CRK_PAINEL_V2"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = GuiParent

--// FUNÇÃO PARA MEMORIZAR PADRÕES DO JOGO
local function CaptureGameDefaults()
	local ok, err = pcall(function()
		local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		local hum = char:WaitForChild("Humanoid", 5)
		if not hum then return end

		gameDefaultSpeed = hum.WalkSpeed
		if hum.UseJumpPower then
			gameDefaultJump = hum.JumpPower
		else
			gameDefaultJump = hum.JumpHeight
		end
	end)
	if not ok then warn("[CRK] Erro ao capturar defaults: " .. tostring(err)) end
end
CaptureGameDefaults()

--// FUNÇÕES VISUAIS (RGB) - um único loop para todos os objetos
local rgbItems = {}

local function ApplyRGBStroke(obj)
	if not obj or not obj.Parent then return end
	local stroke = Instance.new("UIStroke", obj)
	stroke.Thickness = 2
	table.insert(rgbItems, { kind = "stroke", obj = stroke })
end

local function ApplyRGBText(textLabel)
	if not textLabel or not textLabel.Parent then return end
	table.insert(rgbItems, { kind = "text", obj = textLabel })
end

RunService.RenderStepped:Connect(function()
	local color = Color3.fromHSV((tick() % 4) / 4, 1, 1)
	for i = #rgbItems, 1, -1 do
		local item = rgbItems[i]
		local obj = item.obj
		if obj and obj.Parent then
			if item.kind == "stroke" then
				obj.Color = color
			else
				obj.TextColor3 = color
			end
		else
			table.remove(rgbItems, i)
		end
	end
end)

--// LOGIN PANEL
local LoginFrame = Instance.new("Frame", ScreenGui)
LoginFrame.Size = UDim2.new(0,320,0,240)
LoginFrame.Position = UDim2.new(0.5,-160,0.5,-120)
LoginFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
LoginFrame.Active = true
LoginFrame.Draggable = true
Instance.new("UICorner",LoginFrame).CornerRadius = UDim.new(0,16)
ApplyRGBStroke(LoginFrame)

local LoginIcon = Instance.new("ImageLabel", LoginFrame)
LoginIcon.Size = UDim2.new(0,65,0,65)
LoginIcon.Position = UDim2.new(0.5,-32,0,15)
LoginIcon.BackgroundTransparency = 1
LoginIcon.Image = "rbxassetid://96351081727254"
Instance.new("UICorner",LoginIcon).CornerRadius = UDim.new(1,0)

local LoginTitle = Instance.new("TextLabel", LoginFrame)
LoginTitle.Size = UDim2.new(1,0,0,50)
LoginTitle.Position = UDim2.new(0,0,0,80)
LoginTitle.BackgroundTransparency = 1
LoginTitle.Text = "CRK PAINEL V2"
LoginTitle.Font = Enum.Font.GothamBold
LoginTitle.TextSize = 28
LoginTitle.TextXAlignment = Enum.TextXAlignment.Center
ApplyRGBText(LoginTitle)

local PasswordBox = Instance.new("TextBox", LoginFrame)
PasswordBox.Size = UDim2.new(0.8,0,0,40)
PasswordBox.Position = UDim2.new(0.1,0,0.58,0)
PasswordBox.PlaceholderText = "Senha / Password"
PasswordBox.Text = ""
PasswordBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
PasswordBox.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner",PasswordBox).CornerRadius = UDim.new(0,10)

local LoginButton = Instance.new("TextButton", LoginFrame)
LoginButton.Size = UDim2.new(0.8,0,0,35)
LoginButton.Position = UDim2.new(0.1,0,0.82,0)
LoginButton.Text = "LOGIN"
LoginButton.Font = Enum.Font.GothamBold
LoginButton.BackgroundColor3 = Color3.fromRGB(150,0,0)
LoginButton.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner",LoginButton).CornerRadius = UDim.new(0,10)

--// MAIN PANEL
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0,400,0,300)
MainFrame.Position = UDim2.new(0.5,-200,0.5,-150)
MainFrame.BackgroundColor3 = Color3.fromRGB(18,18,18)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner",MainFrame).CornerRadius = UDim.new(0,18)
ApplyRGBStroke(MainFrame)

local Header = Instance.new("Frame",MainFrame)
Header.Size = UDim2.new(1,0,0,45)
Header.BackgroundTransparency = 1

local MiniIcon = Instance.new("ImageLabel",Header)
MiniIcon.Size = UDim2.new(0,24,0,24)
MiniIcon.Position = UDim2.new(0,12,0.5,-12)
MiniIcon.BackgroundTransparency = 1
MiniIcon.Image = "rbxassetid://96351081727254"
Instance.new("UICorner",MiniIcon).CornerRadius = UDim.new(1,0)

local MainTitle = Instance.new("TextLabel",Header)
MainTitle.Size = UDim2.new(0, 150, 1, 0)
MainTitle.Position = UDim2.new(0, 42, 0, 0)
MainTitle.BackgroundTransparency = 1
MainTitle.Text = "CRK PAINEL V2"
MainTitle.Font = Enum.Font.GothamBold
MainTitle.TextSize = 14
MainTitle.TextColor3 = Color3.new(1,1,1)
MainTitle.TextXAlignment = Enum.TextXAlignment.Left
ApplyRGBText(MainTitle)

local CloseButton = Instance.new("TextButton", Header)
CloseButton.Text = "X"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0.5, -15)
CloseButton.BackgroundTransparency = 1
CloseButton.TextColor3 = Color3.new(0.6,0.6,0.6)
CloseButton.TextSize = 18
CloseButton.Font = Enum.Font.GothamBold
CloseButton.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

--// TABS
local TabScroll = Instance.new("ScrollingFrame", MainFrame)
TabScroll.Size = UDim2.new(1, -20, 0, 42)
TabScroll.Position = UDim2.new(0, 10, 0, 50)
TabScroll.BackgroundTransparency = 1
TabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
TabScroll.ScrollBarThickness = 0
TabScroll.ScrollingDirection = Enum.ScrollingDirection.X
pcall(function()
	TabScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
end)

local TabLayout = Instance.new("UIListLayout", TabScroll)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 8)
TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local function createTabBtn(name)
	local btn = Instance.new("TextButton", TabScroll)
	btn.Size = UDim2.new(0, 110, 0, 35)
	btn.Text = name
	btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBlack
	btn.TextSize = 16
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)
	return btn
end

local FarmButton = createTabBtn("FARM")
FarmButton.BackgroundColor3 = Color3.fromRGB(170,0,0)
local BuffButton = createTabBtn("BUFFS")
local OutrosButton = createTabBtn("OUTROS")

local Content = Instance.new("Frame",MainFrame)
Content.Size = UDim2.new(1,-20,1,-110)
Content.Position = UDim2.new(0,10,0,100)
Content.BackgroundTransparency = 1

local function createContainer(name)
	local sf = Instance.new("ScrollingFrame", Content)
	sf.Name = name
	sf.Size = UDim2.new(1,0,1,0)
	sf.BackgroundTransparency = 1
	sf.ScrollBarThickness = 2
	sf.Visible = false
	local layout = Instance.new("UIListLayout", sf)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 6)
	return sf
end

local FarmContainer = createContainer("FarmContainer")
FarmContainer.Visible = true
local BuffsContainer = createContainer("BuffsContainer")
local OutrosContainer = createContainer("OutrosContainer")

--// HELPER: cria e configura keyBox
local function createKeybindBox(parent)
	local keyBox = Instance.new("TextBox", parent)
	keyBox.Size = UDim2.new(0, 30, 0, 22)
	keyBox.Position = UDim2.new(1, -65, 0.5, -11)
	keyBox.BackgroundColor3 = Color3.fromRGB(20,20,20)
	keyBox.TextColor3 = Color3.new(1,1,1)
	keyBox.Font = Enum.Font.GothamBold
	keyBox.TextSize = 12
	keyBox.Text = ""
	keyBox.PlaceholderText = "set"
	keyBox.Visible = false
	Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0,4)
	table.insert(allKeybindBoxes, keyBox)

	keyBox:GetPropertyChangedSignal("Text"):Connect(function()
		local trimmed = keyBox.Text:sub(1, 1):upper()
		if keyBox.Text ~= trimmed then
			keyBox.Text = trimmed
		end
	end)

	return keyBox
end

--// TOGGLE FACTORY
local function createToggleBtn(text, parent, callback, isOneTime)
	local btn = Instance.new("TextButton", parent)
	btn.Size = UDim2.new(1, -5, 0, 38)
	btn.BackgroundColor3 = Color3.fromRGB(30,30,30)
	btn.Text = ""
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

	local title = Instance.new("TextLabel", btn)
	title.Text = text
	title.Size = UDim2.new(0.6, 0, 1, 0)
	title.Position = UDim2.new(0, 12, 0, 0)
	title.BackgroundTransparency = 1
	title.TextColor3 = Color3.new(0.8,0.8,0.8)
	title.Font = Enum.Font.GothamMedium
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextSize = 13

	local status = Instance.new("Frame", btn)
	status.Size = UDim2.new(0, 14, 0, 14)
	status.Position = UDim2.new(1, -25, 0.5, -7)
	status.BackgroundColor3 = Color3.fromRGB(50,50,50)
	Instance.new("UICorner", status).CornerRadius = UDim.new(1,0)

	local keyBox = createKeybindBox(btn)

	local toggled = false
	local function toggleAction()
		if toggled and isOneTime then return end
		local previous = toggled
		toggled = not toggled
		status.BackgroundColor3 = toggled and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50,50,50)

		if callback then
			local ok, err = pcall(callback, toggled)
			if not ok then
				warn("[CRK] Erro no toggle '" .. text .. "': " .. tostring(err))
				toggled = previous
				status.BackgroundColor3 = toggled and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50,50,50)
				if isOneTime then
					title.Text = text .. " [ERRO]"
					title.TextColor3 = Color3.fromRGB(255, 80, 80)
				end
				return
			end
		end

		if isOneTime and toggled then
			title.Text = text .. " [LOADED]"
			title.TextColor3 = Color3.fromRGB(0, 255, 120)
		end
	end

	btn.MouseButton1Click:Connect(toggleAction)
	keybindActions[keyBox] = toggleAction
end

local function createInputToggle(text, parent, defaultVal, onToggle)
	local frame = Instance.new("Frame", parent)
	frame.Size = UDim2.new(1, -5, 0, 38)
	frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

	local title = Instance.new("TextLabel", frame)
	title.Text = text
	title.Size = UDim2.new(0.5, 0, 1, 0)
	title.Position = UDim2.new(0, 12, 0, 0)
	title.BackgroundTransparency = 1
	title.TextColor3 = Color3.new(0.8,0.8,0.8)
	title.Font = Enum.Font.GothamMedium
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextSize = 13

	local input = Instance.new("TextBox", frame)
	input.Size = UDim2.new(0, 45, 0, 22)
	input.Position = UDim2.new(1, -120, 0.5, -11)
	input.BackgroundColor3 = Color3.fromRGB(20,20,20)
	input.TextColor3 = Color3.new(1,1,1)
	input.Text = tostring(defaultVal)
	Instance.new("UICorner", input).CornerRadius = UDim.new(0,4)

	local status = Instance.new("Frame", frame)
	status.Size = UDim2.new(0, 14, 0, 14)
	status.Position = UDim2.new(1, -25, 0.5, -7)
	status.BackgroundColor3 = Color3.fromRGB(50,50,50)
	Instance.new("UICorner", status).CornerRadius = UDim.new(1,0)

	local keyBox = createKeybindBox(frame)

	local toggled = false
	local function toggleAction()
		toggled = not toggled
		status.BackgroundColor3 = toggled and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50,50,50)
		if onToggle then
			local ok, err = pcall(onToggle, toggled)
			if not ok then warn("[CRK] Erro no toggle '" .. text .. "': " .. tostring(err)) end
		end
	end

	local btnTrigger = Instance.new("TextButton", frame)
	btnTrigger.Size = UDim2.new(0, 30, 1, 0)
	btnTrigger.Position = UDim2.new(1, -35, 0, 0)
	btnTrigger.BackgroundTransparency = 1
	btnTrigger.Text = ""
	btnTrigger.MouseButton1Click:Connect(toggleAction)
	keybindActions[keyBox] = toggleAction

	return function() return toggled end, input
end

--// LISTENER DE TECLADO GLOBAL
-- (corrigido: o original tinha "if ... box.Text = \"\" and box.Text = \"set\"" -> erro de sintaxe;
--  e agora funciona mesmo com a caixa de teclas escondida)
UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

	local pressedKey = input.KeyCode.Name:upper()
	for box, action in pairs(keybindActions) do
		if box and box.Parent then
			local key = box.Text
			if key ~= "" and key:upper() == pressedKey then
				local ok, err = pcall(action)
				if not ok then warn("[CRK] Erro no keybind: " .. tostring(err)) end
			end
		end
	end
end)

--// ANTI LAG HUD
local FpsHUD = Instance.new("Frame", ScreenGui)
FpsHUD.Size = UDim2.new(0,120,0,40)
FpsHUD.Position = UDim2.new(0,20,1,-60)
FpsHUD.BackgroundColor3 = Color3.fromRGB(15,15,15)
FpsHUD.BackgroundTransparency = 0.2
FpsHUD.Visible = false
Instance.new("UICorner",FpsHUD).CornerRadius = UDim.new(0,12)

local FPSLabel = Instance.new("TextLabel", FpsHUD)
FPSLabel.Size = UDim2.new(1,0,1,0)
FPSLabel.BackgroundTransparency = 1
FPSLabel.TextColor3 = Color3.fromRGB(255,255,255)
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextSize = 16
FPSLabel.Text = "FPS: 0"

-- Lógica do FPS
local lastTime = tick()
local framesCount = 0
RunService.RenderStepped:Connect(function()
	framesCount = framesCount + 1
	local now = tick()
	if now - lastTime >= 1 then
		if FpsHUD.Visible then
			FPSLabel.Text = "FPS: " .. framesCount
		end
		framesCount = 0
		lastTime = now
	end
end)

--// LÓGICA ANTI LAG ULTRA (reversível: guarda tudo e restaura ao desligar)
local antiLag = {
	active = false,
	parts = {},
	decals = {},
	effects = {},
	skies = {},
	hadGlobalShadows = true,
	qualityLevel = nil,
}

local function handleAntiLag(state)
	if state then
		if antiLag.active then return end
		antiLag.active = true

		antiLag.hadGlobalShadows = Lighting.GlobalShadows
		Lighting.GlobalShadows = false

		local okQ, q = pcall(function() return settings().Rendering.QualityLevel end)
		if okQ and q then
			antiLag.qualityLevel = q
			pcall(function() settings().Rendering.QualityLevel = 1 end)
		end

		for _, v in ipairs(Workspace:GetDescendants()) do
			if v:IsA("BasePart") then
				antiLag.parts[v] = { v.Material, v.Reflectance }
				v.Material = Enum.Material.SmoothPlastic
				v.Reflectance = 0
			elseif v:IsA("Decal") or v:IsA("Texture") then
				antiLag.decals[v] = v.Transparency
				v.Transparency = 1
			end
		end

		for _, v in ipairs(Lighting:GetChildren()) do
			if v:IsA("Sky") then
				antiLag.skies[v] = true
				v.Parent = nil
			elseif v:IsA("Atmosphere") then
				antiLag.effects[v] = { density = v.Density }
				v.Density = 0
			elseif v:IsA("BlurEffect") or v:IsA("BloomEffect") or v:IsA("SunRaysEffect")
				or v:IsA("ColorCorrectionEffect") or v:IsA("DepthOfFieldEffect") then
				antiLag.effects[v] = { enabled = v.Enabled }
				v.Enabled = false
			end
		end
	else
		if not antiLag.active then return end
		antiLag.active = false

		for part, props in pairs(antiLag.parts) do
			if part and part.Parent then
				part.Material = props[1]
				part.Reflectance = props[2]
			end
		end
		antiLag.parts = {}

		for decal, tr in pairs(antiLag.decals) do
			if decal and decal.Parent then decal.Transparency = tr end
		end
		antiLag.decals = {}

		for effect, data in pairs(antiLag.effects) do
			if effect and effect.Parent then
				if effect:IsA("Atmosphere") then
					effect.Density = data.density
				else
					effect.Enabled = data.enabled
				end
			end
		end
		antiLag.effects = {}

		for sky in pairs(antiLag.skies) do
			if sky then sky.Parent = Lighting end
		end
		antiLag.skies = {}

		Lighting.GlobalShadows = antiLag.hadGlobalShadows
		if antiLag.qualityLevel then
			pcall(function() settings().Rendering.QualityLevel = antiLag.qualityLevel end)
		end
	end
end

--// X-RAY / WALLS (só visual: usa LocalTransparencyModifier, não mexe em colisão)
local xrayOriginals = {}
local xrayConn = nil

local function applyXRayToPart(part)
	if part.Transparency >= 1 then return end
	if xrayOriginals[part] == nil then
		xrayOriginals[part] = part.LocalTransparencyModifier
	end
	part.LocalTransparencyModifier = 0.7
end

local function setXRay(state)
	if state then
		local char = LocalPlayer.Character
		for _, v in ipairs(Workspace:GetDescendants()) do
			if v:IsA("BasePart") and (not char or not v:IsDescendantOf(char)) then
				pcall(applyXRayToPart, v)
			end
		end
		xrayConn = Workspace.DescendantAdded:Connect(function(v)
			if v:IsA("BasePart") then
				local char2 = LocalPlayer.Character
				if char2 and v:IsDescendantOf(char2) then return end
				pcall(applyXRayToPart, v)
			end
		end)
	else
		if xrayConn then
			xrayConn:Disconnect()
			xrayConn = nil
		end
		for part, old in pairs(xrayOriginals) do
			if part then
				pcall(function() part.LocalTransparencyModifier = old end)
			end
		end
		table.clear(xrayOriginals)
	end
end

--// REVEAL ANOMAL (aba FARM) - liga/desliga
-- A lógica é a do script original, mas dentro de uma sessão que pode ser
-- desligada: ao desativar, todas as conexões são cortadas e os highlights somem.
local REVEAL_KNOWN_ACTIONS = {
	Tongue = true, Wave = true, Exploded = true,
	SixLegs = true, Broken = true, Negative = true,
}
local revealSession = nil

-- se o painel for reexecutado, derruba uma sessão antiga que tenha ficado viva
if getgenv then
	local ok, g = pcall(getgenv)
	if ok and type(g) == "table" and type(g.__CRK_REVEAL_ANOMAL_STOP) == "function" then
		pcall(g.__CRK_REVEAL_ANOMAL_STOP)
	end
end

local function stopRevealAnomal()
	local session = revealSession
	revealSession = nil
	if session then
		local ok, err = pcall(session.stop)
		if not ok then warn("[CRK] Erro ao parar Reveal Anomal: " .. tostring(err)) end
	end
end

local function startRevealAnomal()
	if revealSession then return end

	local session = {
		stopped = false,
		conns = {},
		listeners = {},
		marks = {},
		matches = {},
		night = nil,
	}

	local function clearMarks()
		for _, h in pairs(session.marks) do
			pcall(function()
				if h and h.Parent then h:Destroy() end
			end)
		end
		table.clear(session.marks)
		table.clear(session.matches)
	end

	local function dropListeners()
		for _, conns in pairs(session.listeners) do
			for _, conn in ipairs(conns) do
				pcall(function() conn:Disconnect() end)
			end
		end
		table.clear(session.listeners)
		for _, conn in ipairs(session.conns) do
			pcall(function() conn:Disconnect() end)
		end
		table.clear(session.conns)
	end

	local function stopSession()
		session.stopped = true
		dropListeners()
		clearMarks()
		if revealSession == session then
			revealSession = nil
		end
		local ok, g = pcall(function() return getgenv and getgenv() end)
		if ok and type(g) == "table" and g.__CRK_REVEAL_ANOMAL_STOP == stopSession then
			g.__CRK_REVEAL_ANOMAL_STOP = nil
		end
	end
	session.stop = stopSession
	revealSession = session

	local okG, g = pcall(function() return getgenv and getgenv() end)
	if okG and type(g) == "table" then
		g.__CRK_REVEAL_ANOMAL_STOP = stopSession
	end

	task.spawn(function()
		local ok, err = pcall(function()
			local state = game:GetService("ReplicatedStorage"):WaitForChild("GameState")
			local agents = workspace:WaitForChild("DeerAgents")
			local visuals = workspace:WaitForChild("DeerVisuals")
			local run = game:GetService("RunService")
			if session.stopped then return end

			local function active()
				if session.stopped then return false end
				local current = state:GetAttribute("Night")
				if state:GetAttribute("Phase") ~= "Night" or state:GetAttribute("NightOver") then
					if session.night ~= nil then clearMarks() end
					session.night = nil
					return false
				end
				if current ~= session.night then
					clearMarks()
					session.night = current
				end
				return session.night ~= nil
			end

			local function record(id, clue)
				if not id or session.matches[id] then return end
				session.matches[id] = clue
				print(("[Deer] Night %s | Deer%s | %s | Storm=%s"):format(
					tostring(session.night), tostring(id), clue, tostring(state:GetAttribute("Storm"))
				))
			end

			local function observe(agent)
				if not active() then return end
				local action = agent:GetAttribute("Action")
				if type(action) ~= "string" or action == "" or action == "SkyGaze" then
					return
				end
				local clue = REVEAL_KNOWN_ACTIONS[action] and action or ("Unrecognized: " .. action)
				record(agent:GetAttribute("Id"), clue)
			end

			local function watch(agent)
				if session.listeners[agent] or not agent:IsA("BasePart") then return end
				local conns = {
					agent:GetAttributeChangedSignal("Action"):Connect(function() observe(agent) end),
					agent:GetAttributeChangedSignal("Id"):Connect(function() observe(agent) end),
				}
				if session.stopped then
					for _, conn in ipairs(conns) do conn:Disconnect() end
					return
				end
				session.listeners[agent] = conns
				observe(agent)
			end

			table.insert(session.conns, agents.ChildAdded:Connect(watch))
			table.insert(session.conns, agents.ChildRemoved:Connect(function(agent)
				for _, conn in ipairs(session.listeners[agent] or {}) do conn:Disconnect() end
				session.listeners[agent] = nil
				local id = agent:GetAttribute("Id")
				if id then session.matches[id] = nil end
			end))

			for _, agent in ipairs(agents:GetChildren()) do watch(agent) end

			table.insert(session.conns, run.Heartbeat:Connect(function()
				if not active() then return end
				for agent in pairs(session.listeners) do observe(agent) end

				local visible = {}
				for _, model in ipairs(visuals:GetChildren()) do
					if model:IsA("Model") then
						local id = model:GetAttribute("AgentId")
						if id and session.matches[id] then
							visible[model] = true
							if not session.marks[model] or session.marks[model].Parent ~= model then
								local h = Instance.new("Highlight")
								h.Name = "MadiumAnomalyHighlight"
								h.Adornee = model
								h.FillColor = Color3.fromRGB(255, 65, 15)
								h.OutlineColor = Color3.fromRGB(255, 235, 30)
								h.FillTransparency = 0.48
								h.OutlineTransparency = 0
								h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								h.Parent = model
								session.marks[model] = h
							end
						end
					end
				end

				for model, h in pairs(session.marks) do
					if not visible[model] then
						h:Destroy()
						session.marks[model] = nil
					end
				end
			end))

			print("[Deer] Watching across rounds")
		end)
		if not ok then
			warn("[CRK] Erro no Reveal Anomal: " .. tostring(err))
			stopRevealAnomal()
		end
	end)
end

--// ABA FARM
createToggleBtn("Farm Peace", FarmContainer, function(s)
	if s then
		loadstring(game:HttpGet("https://raw.githubusercontent.com/VertigoCool99/scripts/refs/heads/main/PeaceKeepers.lua"))()
	end
end, true)
createToggleBtn("Gui Product", FarmContainer, function(s)
	if s then
		loadstring(game:HttpGet("https://raw.githubusercontent.com/rndmq/Serverlist/refs/heads/main/Server87"))()
	end
end, true)
createToggleBtn("Infinity Yield", FarmContainer, function(s)
	if s then
		loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
	end
end, true)
createToggleBtn("Reveal Anomal", FarmContainer, function(s)
	if s then
		startRevealAnomal()
	else
		stopRevealAnomal()
	end
end, false)

--// ABA BUFFS
local function restoreSpeed()
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = gameDefaultSpeed end
end

local function restoreJump()
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		if hum.UseJumpPower then
			hum.JumpPower = gameDefaultJump
		else
			hum.JumpHeight = gameDefaultJump
		end
	end
end

local isSpeed, speedBox = createInputToggle("Speed Hack", BuffsContainer, 50, function(state)
	if not state then restoreSpeed() end
end)
local isJump, jumpBox = createInputToggle("Jump Power", BuffsContainer, 100, function(state)
	if not state then restoreJump() end
end)
createToggleBtn("Noclip", BuffsContainer, function(s) isNoclipActive = s end, false)
createToggleBtn("SpinBot (Anti-Aim)", BuffsContainer, function(s) isSpin = s end, false)
createToggleBtn("NPC Aimbot (Aggro)", BuffsContainer, function(s) isNpcAimbotActive = s end, false)
createToggleBtn("X-Ray / Walls", BuffsContainer, function(s) setXRay(s) end, false)

--// ABA OUTROS
createToggleBtn("Anti Lag Ultra", OutrosContainer, function(s) handleAntiLag(s) end, false)
createToggleBtn("FPS atual", OutrosContainer, function(s) FpsHUD.Visible = s end, false)

createToggleBtn("Hide icon", OutrosContainer, function(s)
	if FloatIconRef and FloatIconRef.Parent then
		FloatIconRef.BackgroundTransparency = s and 1 or 0
		FloatIconRef.ImageTransparency = s and 1 or 0
		local stroke = FloatIconRef:FindFirstChildOfClass("UIStroke")
		if stroke then stroke.Enabled = not s end
	end
	if s then MainFrame.Visible = false end
end, false)

createToggleBtn("PC Keybind", OutrosContainer, function(s)
	for _, box in ipairs(allKeybindBoxes) do
		if box and box.Parent then
			box.Visible = s
		end
	end
end, false)

--// SISTEMA AIMBOT NPC (intervalo de 0.05s + suavização)
local lastAimUpdate = 0
RunService.RenderStepped:Connect(function()
	if not isNpcAimbotActive then return end
	local now = tick()
	if now - lastAimUpdate < 0.05 then return end
	lastAimUpdate = now

	local cam = Workspace.CurrentCamera
	if not cam then return end

	local target = nil
	local maxDist = math.huge
	local char = LocalPlayer.Character

	for _, model in ipairs(Workspace:GetChildren()) do
		if model:IsA("Model") and model ~= char then
			local hum = model:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 and not Players:GetPlayerFromCharacter(model) then
				local root = model:FindFirstChild("HumanoidRootPart")
				if root then
					local screenPos, onScreen = cam:WorldToViewportPoint(root.Position)
					if onScreen and screenPos.Z > 0 then
						local dist = (root.Position - cam.CFrame.Position).Magnitude
						if dist < maxDist then
							maxDist = dist
							target = root
						end
					end
				end
			end
		end
	end

	if target and target.Parent then
		local desired = CFrame.lookAt(cam.CFrame.Position, target.Position)
		cam.CFrame = cam.CFrame:Lerp(desired, 0.35)
	end
end)

--// LOOP DE CORREÇÃO (velocidade, pulo, noclip, spin)
local noclipOriginals = {}

RunService.Stepped:Connect(function()
	local char = LocalPlayer.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")

	if hum then
		pcall(function()
			if isSpeed() then
				hum.WalkSpeed = tonumber(speedBox.Text) or gameDefaultSpeed
			end
			if isJump() then
				local jumpVal = tonumber(jumpBox.Text) or gameDefaultJump
				if hum.UseJumpPower then
					hum.JumpPower = jumpVal
				else
					hum.JumpHeight = jumpVal
				end
			end
		end)
	end

	if isNoclipActive then
		for _, v in ipairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				if noclipOriginals[v] == nil then
					noclipOriginals[v] = v.CanCollide
				end
				v.CanCollide = false
			end
		end
	elseif next(noclipOriginals) then
		for part, collide in pairs(noclipOriginals) do
			if part and part.Parent then part.CanCollide = collide end
		end
		table.clear(noclipOriginals)
	end

	if isSpin then
		local root = char:FindFirstChild("HumanoidRootPart")
		if root then
			root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(25), 0)
		end
	end
end)

--// TROCA DE ABAS
local function switchTab(activeBtn, activeContainer)
	FarmContainer.Visible = false
	BuffsContainer.Visible = false
	OutrosContainer.Visible = false
	FarmButton.BackgroundColor3 = Color3.fromRGB(40,40,40)
	BuffButton.BackgroundColor3 = Color3.fromRGB(40,40,40)
	OutrosButton.BackgroundColor3 = Color3.fromRGB(40,40,40)
	activeContainer.Visible = true
	activeBtn.BackgroundColor3 = Color3.fromRGB(170,0,0)
end

FarmButton.MouseButton1Click:Connect(function() switchTab(FarmButton, FarmContainer) end)
BuffButton.MouseButton1Click:Connect(function() switchTab(BuffButton, BuffsContainer) end)
OutrosButton.MouseButton1Click:Connect(function() switchTab(OutrosButton, OutrosContainer) end)

--// LOGIN (compara com o hash SHA-256 e limita tentativas)
LoginButton.MouseButton1Click:Connect(function()
	local now = os.clock()

	if now < lockedUntil then
		PasswordBox.Text = ""
		PasswordBox.PlaceholderText = string.format("BLOQUEADO: %ds", math.ceil(lockedUntil - now))
		return
	end

	if sha256hex(PASSWORD_SALT .. PasswordBox.Text) == PASSWORD_HASH then
		loginAttempts = 0
		PasswordBox.Text = ""
		LoginFrame.Visible = false
		MainFrame.Visible = true

		if not FloatIconRef then
			FloatIconRef = Instance.new("ImageButton", ScreenGui)
			FloatIconRef.Size = UDim2.new(0,50,0,50)
			FloatIconRef.Position = UDim2.new(0.02,0,0.5,-25)
			FloatIconRef.Image = "rbxassetid://96351081727254"
			FloatIconRef.BackgroundColor3 = Color3.fromRGB(20,20,20)
			Instance.new("UICorner", FloatIconRef).CornerRadius = UDim.new(1,0)
			ApplyRGBStroke(FloatIconRef)
			FloatIconRef.Draggable = true

			FloatIconRef.MouseButton1Click:Connect(function()
				MainFrame.Visible = not MainFrame.Visible
			end)
		end
	else
		PasswordBox.Text = ""
		loginAttempts = loginAttempts + 1
		if loginAttempts >= MAX_LOGIN_ATTEMPTS then
			loginAttempts = 0
			lockedUntil = now + LOGIN_LOCK_SECONDS
			PasswordBox.PlaceholderText = "SENHA INCORRETA - BLOQUEADO"
		else
			PasswordBox.PlaceholderText = string.format("SENHA INCORRETA (%d/%d)", loginAttempts, MAX_LOGIN_ATTEMPTS)
		end
	end
end)
