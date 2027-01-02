--// ONDE COLOCAR A GUI (gethui esconde de scripts do jogo; cai para CoreGui)
local GuiParent
do
	local hui
	if gethui then
		local ok, res = pcall(gethui)
		if ok then hui = res end
	end
	GuiParent = hui or game:GetService("CoreGui")
end

for _, gui in ipairs(GuiParent:GetChildren()) do
	if gui.Name == "CRK_PAINEL" or gui.Name == "CRK_PAINEL_V2" or gui.Name == "CRK_PAINEL_V3" then
		gui:Destroy()
	end
end

-- se o painel for reexecutado, desliga o painel anterior (corta os loops de speed, noclip, spin, aimbot)
if getgenv then
	local okU, gU = pcall(getgenv)
	if okU and type(gU) == "table" and type(gU.__CRK_PAINEL_UNLOAD) == "function" then
		pcall(gU.__CRK_PAINEL_UNLOAD)
		gU.__CRK_PAINEL_UNLOAD = nil
	end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CRK_PAINEL"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
-- bem acima das telas do jogo (o Xadrez Phonk cria uma tela por cima quando comeca partida nova)
ScreenGui.DisplayOrder = 2147483645
ScreenGui.Parent = GuiParent

--// HELPERS DE UI
local trackedConns = {}

local function track(conn)
	table.insert(trackedConns, conn)
	return conn
end

local function disconnectTracked()
	for _, conn in ipairs(trackedConns) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(trackedConns)
end

local function tween(obj, duration, props, style, direction)
	if not obj then return nil end
	local info = TweenInfo.new(duration or 0.15, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end

-- deslize no texto: o gradiente corre de ponta a ponta (Offset 0 -> 1, repete; padrao periodico = loop sem pulo)
local function slideGradient(grad, duration)
	if not grad then return nil end
	grad.Offset = Vector2.new(0, 0)
	local info = TweenInfo.new(duration or 2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1)
	local t = TweenService:Create(grad, info, { Offset = Vector2.new(1, 0) })
	t:Play()
	return t
end

local function corner(parent, radius)
	local c = Instance.new("UICorner", parent)
	c.CornerRadius = UDim.new(0, radius)
	return c
end

local function stroke(parent, color, thickness, transparency)
	local s = Instance.new("UIStroke", parent)
	s.Color = color or C.stroke
	s.Thickness = thickness or 1
	s.Transparency = transparency or 0.5
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	return s
end
--// HELPER DE ICONE (ImageLabel branco tingido)
local function applyIcon(img, key, color)
	local def = ICONS[key] or ICONS.zap
	img.Image = "rbxassetid://" .. tostring(def[1])
	img.ImageRectOffset = Vector2.new(def[2], def[3])
	img.ImageRectSize = Vector2.new(ICON_SHEET, ICON_SHEET)
	if color then
		img.ImageColor3 = color
	end
	return img
end

local function icon(parent, key, size, color)
	local img = Instance.new("ImageLabel", parent)
	img.Name = "Icon"
	img.BackgroundTransparency = 1
	img.Size = UDim2.new(0, size, 0, size)
	img.ScaleType = Enum.ScaleType.Fit
	applyIcon(img, key, color or C.accent)
	return img
end

--// NOTIFICACOES (toasts)
local ToastHolder = Instance.new("Frame", ScreenGui)
ToastHolder.Name = "ToastHolder"
ToastHolder.Size = UDim2.new(0, 300, 0, 400)
ToastHolder.Position = UDim2.new(0.5, -150, 0, 40)
ToastHolder.BackgroundTransparency = 1
ToastHolder.ClipsDescendants = false
ToastHolder.ZIndex = 50
local ToastLayout = Instance.new("UIListLayout", ToastHolder)
ToastLayout.Padding = UDim.new(0, 8)
ToastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function notify(title, body, color)
	if not ScreenGui.Parent then return end
	local toast = Instance.new("Frame", ToastHolder)
	toast.Name = "Toast"
	toast.Size = UDim2.new(1, 0, 0, 54)
	toast.BackgroundColor3 = C.card
	toast.BackgroundTransparency = 0.05
	toast.BorderSizePixel = 0
	corner(toast, 12)
	stroke(toast, C.stroke, 1, 0.5)

	local bar = Instance.new("Frame", toast)
	bar.Size = UDim2.new(0, 4, 1, -12)
	bar.Position = UDim2.new(0, 8, 0, 6)
	bar.BackgroundColor3 = color or C.accent
	bar.BorderSizePixel = 0
	corner(bar, 2)

	local tl = Instance.new("TextLabel", toast)
	tl.Text = title or ""
	tl.Font = Enum.Font.GothamBold
	tl.TextSize = 13
	tl.TextColor3 = C.text
	tl.TextXAlignment = Enum.TextXAlignment.Left
	tl.BackgroundTransparency = 1
	tl.Size = UDim2.new(1, -30, 0, 20)
	tl.Position = UDim2.new(0, 20, 0, 6)

	local bl = Instance.new("TextLabel", toast)
	bl.Text = body or ""
	bl.Font = Enum.Font.Gotham
	bl.TextSize = 12
	bl.TextColor3 = C.muted
	bl.TextXAlignment = Enum.TextXAlignment.Left
	bl.BackgroundTransparency = 1
	bl.Size = UDim2.new(1, -30, 0, 18)
	bl.Position = UDim2.new(0, 20, 0, 27)

	tween(toast, 0.2, { BackgroundTransparency = 0.05 })
	task.delay(3, function()
		if toast and toast.Parent then
			tween(toast, 0.2, { BackgroundTransparency = 1 })
			tween(bar, 0.2, { BackgroundTransparency = 1 })
			tween(tl, 0.2, { TextTransparency = 1 })
			tween(bl, 0.2, { TextTransparency = 1 })
			local st = toast:FindFirstChildOfClass("UIStroke")
			if st then tween(st, 0.2, { Transparency = 1 }) end
			task.delay(0.25, function()
				if toast and toast.Parent then toast:Destroy() end
			end)
		end
	end)
end

--// FUNDO ANIMADO (orbs de gradiente + vídeo/imagem opcional)
MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 660, 0, 440)
MainFrame.Position = UDim2.new(0.5, -330, 0.5, -220)
MainFrame.BackgroundColor3 = C.bg
MainFrame.BackgroundTransparency = 0.02
MainFrame.Visible = false
MainFrame.BorderSizePixel = 0
MainFrame.ZIndex = 10
MainFrame.ClipsDescendants = true
corner(MainFrame, 18)
stroke(MainFrame, C.stroke, 1, 0.45)

-- escala automática: a janela cabe em qualquer tela (PC e celular)
local winScale = Instance.new("UIScale", MainFrame)
winScale.Scale = 1
local function fitWindow()
	local screenSize = ScreenGui.AbsoluteSize
	if (not screenSize or screenSize.X == 0) and workspace.CurrentCamera then
		screenSize = workspace.CurrentCamera.ViewportSize
	end
	local k = 1
	if screenSize and screenSize.X and screenSize.Y and screenSize.X > 0 and screenSize.Y > 0 then
		k = math.min(1, (screenSize.X - 24) / 660, (screenSize.Y - 16) / 440)
		k = math.max(k, 0.45)
	end
	winScale.Scale = k
	MainFrame.Position = UDim2.new(0.5, -330 * k, 0.5, -220 * k)
	if LoginScale then
		LoginScale.Scale = k
		LoginFrame.Position = UDim2.new(0.5, -190 * k, 0.5, -165 * k)
	end
	return k
end
fitWindow()
track(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitWindow))

local BgLayer = Instance.new("Frame", MainFrame)
BgLayer.Name = "BgLayer"
BgLayer.Size = UDim2.new(1, 0, 1, 0)
BgLayer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BgLayer.BackgroundTransparency = 0
BgLayer.BorderSizePixel = 0
BgLayer.ClipsDescendants = true
BgLayer.ZIndex = 1

-- mídia opcional (vídeo ou imagem)
if CONFIG.BG_VIDEO ~= "" then
	pcall(function()
		local v = Instance.new("VideoFrame", BgLayer)
		local okA = pcall(function() v.Video = CONFIG.BG_VIDEO end)
		if not okA then pcall(function() v.VideoId = CONFIG.BG_VIDEO end) end
		v.Size = UDim2.new(1, 0, 1, 0)
		v.Looped = true
		v.Playing = true
		v.Volume = 0
		v.BackgroundTransparency = 1
	end)
elseif CONFIG.BG_IMAGE ~= "" then
	pcall(function()
		local img = Instance.new("ImageLabel", BgLayer)
		img.Image = CONFIG.BG_IMAGE
		img.Size = UDim2.new(1, 0, 1, 0)
		img.BackgroundTransparency = 1
		img.ImageTransparency = 0.4
		img.ScaleType = Enum.ScaleType.Crop
	end)
end

-- fundo: gradiente animado (uma camada) + dois glows sutis movidos por TweenService (sem loop Lua por frame)
corner(BgLayer, 18)
local bgGrad = Instance.new("UIGradient", BgLayer)
bgGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 4, 10)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(6, 6, 8)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 3, 8)),
})
bgGrad.Rotation = 20
local bgTween = TweenService:Create(bgGrad, TweenInfo.new(14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Rotation = 70 })
bgTween:Play()

local Scrim = Instance.new("Frame", MainFrame)
Scrim.Name = "Scrim"
Scrim.Size = UDim2.new(1, 0, 1, 0)
Scrim.BackgroundColor3 = C.bg
Scrim.BackgroundTransparency = (CONFIG.BG_VIDEO ~= "" or CONFIG.BG_IMAGE ~= "") and 0.3 or 1
Scrim.ZIndex = 2
corner(Scrim, 18)
Scrim.BorderSizePixel = 0

