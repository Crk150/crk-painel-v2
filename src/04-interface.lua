--// SIDEBAR
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Name = "Sidebar"
Sidebar.Position = UDim2.new(0, 10, 0, 10)
Sidebar.Size = UDim2.new(0, 168, 1, -20)
Sidebar.BackgroundColor3 = C.sidebar
Sidebar.BackgroundTransparency = 0.04
Sidebar.ZIndex = 5
Sidebar.BorderSizePixel = 0
corner(Sidebar, 16)
stroke(Sidebar, C.stroke, 1, 0.35)

local LogoBox = Instance.new("Frame", Sidebar)
LogoBox.Size = UDim2.new(1, 0, 0, 82)
LogoBox.BackgroundTransparency = 1
LogoBox.Active = true

--// IDENTIDADE: avatar, apelido e nick de quem executou o script
do
	-- halo suave atras do avatar (some para o canto, no tom do tema)
	local LogoGlow = Instance.new("Frame", LogoBox)
	LogoGlow.Name = "LogoGlow"
	LogoGlow.Size = UDim2.new(0, 64, 0, 64)
	LogoGlow.Position = UDim2.new(0, 4, 0, 6)
	LogoGlow.BackgroundColor3 = C.accent
	LogoGlow.BorderSizePixel = 0
	Instance.new("UICorner", LogoGlow).CornerRadius = UDim.new(1, 0)
	local glowGrad = Instance.new("UIGradient", LogoGlow)
	glowGrad.Rotation = 45
	glowGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.55),
		NumberSequenceKeypoint.new(0.55, 0.85),
		NumberSequenceKeypoint.new(1, 1),
	})

	-- anel em gradiente vermelho -> rosa ao redor do avatar (mesma paleta do login)
	local LogoRing = Instance.new("Frame", LogoBox)
	LogoRing.Name = "LogoRing"
	LogoRing.Size = UDim2.new(0, 54, 0, 54)
	LogoRing.Position = UDim2.new(0, 9, 0, 11)
	LogoRing.BackgroundColor3 = C.accent
	LogoRing.BorderSizePixel = 0
	Instance.new("UICorner", LogoRing).CornerRadius = UDim.new(1, 0)
	local ringGrad = Instance.new("UIGradient", LogoRing)
	ringGrad.Rotation = 45
	ringGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
	})
	slideGradient(ringGrad, 3.2)

	local Logo = Instance.new("ImageLabel", LogoBox)
	Logo.Name = "Logo"
	Logo.Size = UDim2.new(0, 48, 0, 48)
	Logo.Position = UDim2.new(0, 12, 0, 14)
	Logo.BackgroundColor3 = C.card
	Logo.BorderSizePixel = 0
	Logo.ScaleType = Enum.ScaleType.Fit
	Logo.Image = CONFIG.ICON_IMAGE
	Instance.new("UICorner", Logo).CornerRadius = UDim.new(1, 0)

	-- avatar de quem executou o script; o icone do CONFIG fica de apoio ate a foto chegar
	task.spawn(function()
		local okThumb, thumb = pcall(function()
			return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
		end)
		if okThumb and type(thumb) == "string" and thumb ~= "" and Logo.Parent then
			Logo.Image = thumb
		end
	end)

	local nick = LocalPlayer.DisplayName
	local user = LocalPlayer.Name

	local Brand = Instance.new("TextLabel", LogoBox)
	Brand.Text = (nick ~= "" and nick) or "JOGADOR"
	Brand.Font = Enum.Font.GothamBlack
	Brand.TextSize = math.clamp(math.floor(21 * 7 / math.max(1, #Brand.Text)), 12, 21)
	Brand.TextColor3 = Color3.fromRGB(255, 255, 255)
	Brand.TextXAlignment = Enum.TextXAlignment.Left
	Brand.TextTruncate = Enum.TextTruncate.AtEnd
	Brand.BackgroundTransparency = 1
	Brand.Size = UDim2.new(0, 90, 0, 24)
	Brand.Position = UDim2.new(0, 68, 0, 16)
	local brandGrad = Instance.new("UIGradient", Brand)
	brandGrad.Rotation = 0
	brandGrad.Color = SLIDE_GRAD
	slideGradient(brandGrad, 3.0)

	local BrandSub = Instance.new("TextLabel", LogoBox)
	BrandSub.Text = (user ~= "" and user) or "-"
	BrandSub.Font = Enum.Font.GothamBold
	BrandSub.TextSize = math.clamp(math.floor(10 * 12 / math.max(1, #BrandSub.Text)), 8, 10)
	BrandSub.TextColor3 = Color3.fromRGB(255, 255, 255)
	BrandSub.TextXAlignment = Enum.TextXAlignment.Left
	BrandSub.TextTruncate = Enum.TextTruncate.AtEnd
	BrandSub.BackgroundTransparency = 1
	BrandSub.Size = UDim2.new(0, 74, 0, 14)
	BrandSub.Position = UDim2.new(0, 68, 0, 42)
	local subGrad = Instance.new("UIGradient", BrandSub)
	subGrad.Rotation = 45
	subGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 168, 176)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 128, 178)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 168, 176)),
	})
	slideGradient(subGrad, 3.6)

	local Crown = icon(LogoBox, "crown", 12, C.accent)
	Crown.Position = UDim2.new(0, 146, 0, 44)
end

local Divider = Instance.new("Frame", Sidebar)
Divider.Name = "Divider"
Divider.Size = UDim2.new(1, -24, 0, 1)
Divider.Position = UDim2.new(0, 12, 0, 80)
Divider.BackgroundColor3 = C.stroke
Divider.BackgroundTransparency = 0.45
Divider.BorderSizePixel = 0

local NavHolder = Instance.new("Frame", Sidebar)
NavHolder.Name = "NavHolder"
NavHolder.Size = UDim2.new(1, 0, 1, -216)
NavHolder.Position = UDim2.new(0, 0, 0, 92)
NavHolder.BackgroundTransparency = 1
local NavLayout = Instance.new("UIListLayout", NavHolder)
NavLayout.Padding = UDim.new(0, 8)
NavLayout.SortOrder = Enum.SortOrder.LayoutOrder

local NavPad = Instance.new("UIPadding", NavHolder)
NavPad.PaddingLeft = UDim.new(0, 10)
NavPad.PaddingRight = UDim.new(0, 10)
NavPad.PaddingTop = UDim.new(0, 4)

local StatusCard = Instance.new("Frame", Sidebar)
StatusCard.Name = "StatusCard"
StatusCard.Size = UDim2.new(1, -20, 0, 50)
StatusCard.Position = UDim2.new(0, 10, 1, -116)
StatusCard.BackgroundColor3 = C.card
StatusCard.BackgroundTransparency = 0.05
StatusCard.BorderSizePixel = 0
corner(StatusCard, 12)
stroke(StatusCard, C.stroke, 1, 0.5)

local StatusIcon = icon(StatusCard, "info", 16, C.accent)
StatusIcon.Position = UDim2.new(0, 12, 0, 17)

local StatusTitle = Instance.new("TextLabel", StatusCard)
StatusTitle.Text = "Desempenho"
StatusTitle.Font = Enum.Font.GothamBold
StatusTitle.TextSize = 11
StatusTitle.TextColor3 = C.text
StatusTitle.TextXAlignment = Enum.TextXAlignment.Left
StatusTitle.BackgroundTransparency = 1
StatusTitle.Size = UDim2.new(1, -40, 0, 14)
StatusTitle.Position = UDim2.new(0, 34, 0, 8)

local StatusDot = Instance.new("Frame", StatusCard)
StatusDot.Size = UDim2.new(0, 6, 0, 6)
StatusDot.Position = UDim2.new(0, 34, 0, 30)
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local StatusOnline = Instance.new("TextLabel", StatusCard)
StatusOnline.Text = "FPS --  ·  -- ms"
StatusOnline.Font = Enum.Font.Gotham
StatusOnline.TextSize = 11
StatusOnline.TextColor3 = C.green
StatusOnline.TextXAlignment = Enum.TextXAlignment.Left
StatusOnline.BackgroundTransparency = 1
StatusOnline.Size = UDim2.new(1, -60, 0, 14)
StatusOnline.Position = UDim2.new(0, 46, 0, 26)

local SidebarFooter = Instance.new("Frame", Sidebar)
SidebarFooter.Size = UDim2.new(1, 0, 0, 54)
SidebarFooter.Position = UDim2.new(0, 0, 1, -56)
SidebarFooter.BackgroundTransparency = 1

local FooterCrown = icon(SidebarFooter, "crown", 20, C.accent)
FooterCrown.Position = UDim2.new(0, 14, 0, 18)

local FooterTitle = Instance.new("TextLabel", SidebarFooter)
FooterTitle.Text = "CRK PAINEL v3.1"
FooterTitle.Font = Enum.Font.GothamBlack
FooterTitle.TextSize = 12
FooterTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
FooterTitle.TextXAlignment = Enum.TextXAlignment.Left
FooterTitle.BackgroundTransparency = 1
FooterTitle.Size = UDim2.new(1, -46, 0, 14)
FooterTitle.Position = UDim2.new(0, 44, 0, 17)
-- CRK PANEL em gradiente vermelho -> rosa com deslize
local footerGrad = Instance.new("UIGradient", FooterTitle)
footerGrad.Rotation = 0
footerGrad.Color = SLIDE_GRAD
slideGradient(footerGrad, 2.2)

local FooterSub = Instance.new("TextLabel", SidebarFooter)
FooterSub.Text = "RightControl mostra e esconde"
FooterSub.Font = Enum.Font.Gotham
FooterSub.TextSize = 9
FooterSub.TextColor3 = C.muted
FooterSub.TextXAlignment = Enum.TextXAlignment.Left
FooterSub.BackgroundTransparency = 1
FooterSub.Size = UDim2.new(1, -46, 0, 12)
FooterSub.Position = UDim2.new(0, 44, 0, 32)

--// CONTEUDO
local Content = Instance.new("Frame", MainFrame)
Content.Name = "Content"
Content.Size = UDim2.new(1, -200, 1, 0)
Content.Position = UDim2.new(0, 190, 0, 0)
Content.BackgroundTransparency = 1
Content.ZIndex = 5

local Header = Instance.new("Frame", Content)
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 68)
Header.BackgroundTransparency = 1
Header.Active = true

local PageIcon = Instance.new("ImageLabel", Header)
PageIcon.Name = "PageIcon"
PageIcon.BackgroundTransparency = 1
PageIcon.Size = UDim2.new(0, 30, 0, 30)
-- centralizado com o titulo: label em y=8 com 36 de altura -> centro em 26 (11 + 15)
PageIcon.Position = UDim2.new(0, 17, 0, 11)
PageIcon.ScaleType = Enum.ScaleType.Fit
applyIcon(PageIcon, "zap", C.accent)
-- gradiente prismatico do icone: ligado so na aba Dev (switchTab)
C.pageIconGrad = Instance.new("UIGradient", PageIcon)
C.pageIconGrad.Color = C.prismaGrad
C.pageIconGrad.Enabled = false
slideGradient(C.pageIconGrad, 2.8)

local PageTitle = Instance.new("TextLabel", Header)
PageTitle.Name = "PageTitle"
PageTitle.Text = "FARM"
PageTitle.Font = Enum.Font.GothamBlack
PageTitle.TextSize = 32
PageTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.BackgroundTransparency = 1
PageTitle.Size = UDim2.new(0, 280, 0, 36)
PageTitle.Position = UDim2.new(0, 52, 0, 8)
pcall(function()
	PageTitle.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Italic)
end)
-- titulo da aba aberta em gradiente vermelho -> rosa (acompanha a largura do texto) com deslize
pcall(function() PageTitle.AutomaticSize = Enum.AutomaticSize.X end)
local pageGrad = Instance.new("UIGradient", PageTitle)
pageGrad.Rotation = 0
pageGrad.Color = SLIDE_GRAD
slideGradient(pageGrad, 2.4)

local PageSub = Instance.new("TextLabel", Header)
PageSub.Name = "PageSub"
PageSub.Text = ""
PageSub.Font = Enum.Font.Gotham
PageSub.TextSize = 12
PageSub.TextColor3 = C.muted
PageSub.TextXAlignment = Enum.TextXAlignment.Left
PageSub.BackgroundTransparency = 1
PageSub.Size = UDim2.new(0.7, 0, 0, 16)
PageSub.Position = UDim2.new(0, 54, 0, 46)

local CloseButton = Instance.new("TextButton", Header)
CloseButton.Name = "CloseButton"
CloseButton.Text = ""
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -44, 0, 14)
CloseButton.BackgroundColor3 = C.card
CloseButton.BackgroundTransparency = 0.1
CloseButton.AutoButtonColor = false
corner(CloseButton, 9)
stroke(CloseButton, C.stroke, 1, 0.5)

-- X em icone vetorial com gradiente vermelho -> rosa
local CloseIcon = icon(CloseButton, "close", 14, Color3.fromRGB(255, 255, 255))
CloseIcon.Name = "CloseIcon"
CloseIcon.Position = UDim2.new(0.5, -7, 0.5, -7)
local closeGrad = Instance.new("UIGradient", CloseIcon)
closeGrad.Rotation = 45
closeGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 51, 85)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 90, 130)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 200)),
})

CloseButton.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)
CloseButton.MouseEnter:Connect(function()
	tween(CloseButton, 0.12, { BackgroundColor3 = C.accent })
end)
CloseButton.MouseLeave:Connect(function()
	tween(CloseButton, 0.12, { BackgroundColor3 = C.card })
end)

local dragTarget = nil
local dragMoved = false
local dragStartPos = nil
local dragStartInput = nil

-- arrastar = posicao original + delta do mouse (nao usa AbsolutePosition, entao nao pula por inset/escala)
track(UIS.InputChanged:Connect(function(input)
	if dragTarget and dragTarget.Parent and dragStartPos and dragStartInput then
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local pos = input.Position
			if pos then
				local dx = pos.X - dragStartInput.X
				local dy = pos.Y - dragStartInput.Y
				if (not dragMoved) and (math.abs(dx) + math.abs(dy)) >= 4 then
					dragMoved = true
				end
				dragTarget.Position = UDim2.new(
					dragStartPos.X.Scale, dragStartPos.X.Offset + dx,
					dragStartPos.Y.Scale, dragStartPos.Y.Offset + dy
				)
			end
		end
	end
end))

track(UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragTarget = nil
		dragStartPos = nil
		dragStartInput = nil
	end
end))

local function makeDraggable(handle, target)
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if input.Position then
				dragTarget = target or handle
				dragMoved = false
				dragStartPos = dragTarget.Position
				dragStartInput = input.Position
			end
		end
	end)
end
makeDraggable(Header, MainFrame)
makeDraggable(LogoBox, MainFrame)

--// ANIMACOES DE TEXTO (so visual: nada aqui muda o funcionamento do painel)
-- facho de brilho rosa que atravessa o nome do card quando o mouse passa por cima
local function textShine(label, card, shineColor, rainbow)
	local clip = Instance.new("Frame", card)
	clip.Name = "ShineClip"
	clip.BackgroundTransparency = 1
	clip.ClipsDescendants = true
	local sizeY = label.Size.Y
	clip.Size = UDim2.new(0, 0, sizeY.Scale, sizeY.Offset)
	clip.Position = label.Position
	clip.ZIndex = 30
	clip.Visible = false
	local copy = Instance.new("TextLabel", clip)
	copy.Name = "Shine"
	copy.BackgroundTransparency = 1
	copy.Font = label.Font
	copy.TextSize = label.TextSize
	copy.TextXAlignment = label.TextXAlignment
	copy.TextYAlignment = label.TextYAlignment
	copy.TextColor3 = shineColor or Color3.fromRGB(255, 146, 190)
	if rainbow then
		copy.TextColor3 = Color3.fromRGB(255, 255, 255)
		local shineGrad = Instance.new("UIGradient", copy)
		shineGrad.Color = C.prismaGrad
		slideGradient(shineGrad, 1.4)
	end
	copy.Size = UDim2.new(1, 0, 1, 0)
	local busy = false
	return function()
		if busy or not clip.Parent then return end
		local w = label.AbsoluteSize.X
		if w <= 0 then return end
		busy = true
		copy.Text = label.Text
		copy.TextTransparency = 0
		clip.Size = UDim2.new(0, 0, sizeY.Scale, sizeY.Offset)
		clip.Visible = true
		tween(clip, 0.45, { Size = UDim2.new(0, w, sizeY.Scale, sizeY.Offset) })
		task.delay(0.47, function()
			if not clip.Parent then return end
			tween(copy, 0.18, { TextTransparency = 1 })
			task.delay(0.2, function()
				clip.Visible = false
				busy = false
			end)
		end)
	end
end

-- pulso suave na cor do nome enquanto a funcao esta ligada
local function textPulse(label, pulseColor)
	local baseColor = nil
	local tw = nil
	local function stop()
		if tw then
			pcall(function() tw:Cancel() end)
			tw = nil
		end
		if baseColor then
			label.TextColor3 = baseColor
			baseColor = nil
		end
	end
	local function start()
		if tw then return end
		baseColor = label.TextColor3
		tw = TweenService:Create(label, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
			TextColor3 = pulseColor or Color3.fromRGB(255, 170, 200),
		})
		tw:Play()
	end
	return start, stop
end

-- ao abrir a aba, os textos e icones dos cards entram em cascata (fade em sequencia)
local function cascadeTexts(container)
	local token = (container:GetAttribute("Cascata") or 0) + 1
	container:SetAttribute("Cascata", token)
	local baseMap = C.cascadeBase
	local groups = {}
	for _, child in ipairs(container:GetChildren()) do
		if child:IsA("GuiObject") and child.Visible then
			local fades = {}
			for _, d in ipairs(child:GetDescendants()) do
				if d:IsA("GuiObject") and d.Visible and d.Name ~= "Shine" then
					local prop = nil
					if d:IsA("TextLabel") then
						prop = "TextTransparency"
					elseif d:IsA("ImageLabel") then
						prop = "ImageTransparency"
					end
					if prop then
						-- guarda o valor original uma vez: nao pega a transparencia do meio da animacao
						local entry = baseMap[d]
						if not entry then
							entry = { prop = prop, base = d[prop] }
							baseMap[d] = entry
						end
						fades[#fades + 1] = { d, prop, entry.base }
					end
				end
			end
			if #fades > 0 then
				groups[#groups + 1] = fades
				for _, f in ipairs(fades) do
					if f[3] < 1 then f[1][f[2]] = 1 end
				end
			end
		end
	end
	for i, fades in ipairs(groups) do
		task.delay((i - 1) * 0.04, function()
			if container:GetAttribute("Cascata") ~= token then return end
			for _, f in ipairs(fades) do
				local obj, prop, base = f[1], f[2], f[3]
				if obj.Parent then
					tween(obj, 0.18, { [prop] = base })
				end
			end
		end)
	end
end

--// LEGENDA DAS FUNCOES: tocar no card abre, em baixo dele, um card informativo igual as subfuncoes
local descOnTap, descOnHover, descHold
do
	local descPanels = setmetatable({}, { __mode = "k" })
	local descParts = setmetatable({}, { __mode = "k" })
	local descHeights = {}
	local openPanel = nil

	local function layoutOrder(container)
		if not container or container:GetAttribute("OrdemCards") then return end
		container:SetAttribute("OrdemCards", true)
		local i = 0
		for _, child in ipairs(container:GetChildren()) do
			if child:IsA("GuiObject") then
				i = i + 1
				child.LayoutOrder = i * 2
			end
		end
	end

	local function alphaParts(panel)
		local list = descParts[panel]
		if not list then
			list = { { panel, "BackgroundTransparency", 0.12 } }
			local st = panel:FindFirstChildOfClass("UIStroke")
			if st then list[#list + 1] = { st, "Transparency", 0.45 } end
			local ic = panel:FindFirstChild("Info")
			if ic then list[#list + 1] = { ic, "ImageTransparency", 0 } end
			local tx = panel:FindFirstChild("DescText")
			if tx then list[#list + 1] = { tx, "TextTransparency", 0 } end
			descParts[panel] = list
		end
		return list
	end

	local function getPanel(card, text)
		local panel = descPanels[card]
		if panel and panel.Parent then
			return panel
		end
		local container = card.Parent
		layoutOrder(container)
		local cardW = card.AbsoluteSize.X
		if cardW <= 0 then cardW = 340 end
		local textW = math.max(120, cardW - 74)
		local textH = 18
		local okT, ts = pcall(function() return game:GetService("TextService") end)
		if okT and ts then
			local okSz, sz = pcall(function()
				return ts:GetTextSize(text, 12, Enum.Font.GothamMedium, Vector2.new(textW, 400))
			end)
			if okSz and type(sz) == "Vector2" then
				textH = sz.Y
			end
		end
		local h = math.clamp(math.floor(textH) + 20, 32, 96)

		panel = Instance.new("Frame", container)
		panel.Name = "DescRow"
		panel.Size = UDim2.new(1, -4, 0, 0)
		panel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		panel.BackgroundTransparency = 0.12
		panel.BorderSizePixel = 0
		panel.ClipsDescendants = true
		panel.LayoutOrder = (card.LayoutOrder or 0) + 1
		panel.Visible = false
		corner(panel, 12)
		stroke(panel, C.stroke, 1, 0.45)
		local goldPanel = C.isGoldParent(container)
		local pGrad = Instance.new("UIGradient", panel)
		pGrad.Rotation = 0
		pGrad.Color = goldPanel and C.cardGradGold or CARD_GRAD

		local ic = icon(panel, "info", 14, goldPanel and C.gold or C.accent)
		ic.Name = "Info"
		ic.Position = UDim2.new(0, 34, 0, 10)

		local tx = Instance.new("TextLabel", panel)
		tx.Name = "DescText"
		tx.Text = text
		tx.Font = Enum.Font.GothamMedium
		tx.TextSize = 12
		tx.TextColor3 = C.muted
		tx.BackgroundTransparency = 1
		tx.TextXAlignment = Enum.TextXAlignment.Left
		tx.TextYAlignment = Enum.TextYAlignment.Top
		tx.TextWrapped = true
		tx.Size = UDim2.new(1, -74, 0, h - 12)
		tx.Position = UDim2.new(0, 56, 0, 9)

		descPanels[card] = panel
		descHeights[panel] = h
		return panel
	end

	local function showPanel(panel)
		local h = descHeights[panel] or 32
		local parts = alphaParts(panel)
		panel.Visible = true
		panel.Size = UDim2.new(1, -4, 0, 0)
		for _, f in ipairs(parts) do
			f[1][f[2]] = 1
			tween(f[1], 0.22, { [f[2]] = f[3] })
		end
		tween(panel, 0.22, { Size = UDim2.new(1, -4, 0, h) })
	end

	local function hidePanel(panel)
		local parts = alphaParts(panel)
		for _, f in ipairs(parts) do
			f[1][f[2]] = f[3]
			tween(f[1], 0.18, { [f[2]] = 1 })
		end
		tween(panel, 0.18, { Size = UDim2.new(1, -4, 0, 0) })
		task.delay(0.2, function()
			if panel.Parent and panel.Size.Y.Offset <= 0 and panel.Size.Y.Scale == 0 then
				panel.Visible = false
			end
		end)
	end

	descOnTap = function(card, text)
		local function activate()
			local cur = openPanel
			if cur and cur ~= descPanels[card] then
				hidePanel(cur)
				openPanel = nil
			end
			if type(text) ~= "string" or text == "" then
				if openPanel then
					hidePanel(openPanel)
					openPanel = nil
				end
				return
			end
			local already = descPanels[card]
			if openPanel and already and openPanel == already and openPanel.Visible then
				hidePanel(openPanel)
				openPanel = nil
				return
			end
			local panel = getPanel(card, text)
			openPanel = panel
			showPanel(panel)
		end
		if card:IsA("GuiButton") then
			card.MouseButton1Click:Connect(activate)
			return
		end
		local tap = Instance.new("TextButton", card)
		tap.Name = "DescTap"
		tap.Text = ""
		tap.AutoButtonColor = false
		tap.BackgroundTransparency = 1
		tap.BorderSizePixel = 0
		tap.Size = UDim2.new(1, 0, 1, 0)
		tap.ZIndex = 0
		tap.MouseButton1Click:Connect(activate)
	end

	descOnHover = function(card, text)
		if type(text) ~= "string" or text == "" then return end
		card.MouseEnter:Connect(function()
			if openPanel and openPanel == descPanels[card] and openPanel.Visible then return end
			local panel = getPanel(card, text)
			openPanel = panel
			showPanel(panel)
		end)
	end

	-- segurar abre/fecha a legenda (botoes de acao da aba Dev): devolve a funcao que faz o toggle
	descHold = function(card, text)
		return function()
			local already = descPanels[card]
			local cur = openPanel
			if cur and cur ~= already then
				hidePanel(cur)
				openPanel = nil
			end
			if type(text) ~= "string" or text == "" then return end
			if openPanel and already and openPanel == already and openPanel.Visible then
				hidePanel(openPanel)
				openPanel = nil
				return
			end
			local panel = getPanel(card, text)
			openPanel = panel
			showPanel(panel)
		end
	end
end

--// CONFIRMACAO (ex.: Encerrar painel): o botao Confirmar so libera 5 s depois do aviso
local showConfirm
do
	local Mask = Instance.new("Frame", ScreenGui)
	Mask.Name = "ConfirmMask"
	Mask.Size = UDim2.new(1, 0, 1, 0)
	Mask.BackgroundColor3 = Color3.fromRGB(8, 5, 6)
	Mask.BackgroundTransparency = 0.45
	Mask.BorderSizePixel = 0
	Mask.ZIndex = 70
	Mask.Visible = false
	Mask.Active = true

	local Card = Instance.new("Frame", Mask)
	Card.Name = "ConfirmCard"
	Card.Size = UDim2.new(0, 340, 0, 170)
	Card.Position = UDim2.new(0.5, -170, 0.5, -85)
	Card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Card.BorderSizePixel = 0
	Card.ZIndex = 71
	corner(Card, 16)
	local cardBg = Instance.new("UIGradient", Card)
	cardBg.Rotation = 20
	cardBg.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 5, 14)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 5, 8)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 3, 12)),
	})
	local cardStroke = stroke(Card, Color3.fromRGB(255, 255, 255), 1.5, 0.02)
	local cardStrokeGrad = Instance.new("UIGradient", cardStroke)
	cardStrokeGrad.Rotation = 45
	cardStrokeGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
	})

	local title = Instance.new("TextLabel", Card)
	title.Text = "Encerrar painel?"
	title.Font = Enum.Font.GothamBlack
	title.TextSize = 20
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.BackgroundTransparency = 1
	title.Size = UDim2.new(1, -32, 0, 26)
	title.Position = UDim2.new(0, 16, 0, 18)
	title.ZIndex = 72
	local titleGrad = Instance.new("UIGradient", title)
	titleGrad.Rotation = 0
	titleGrad.Color = SLIDE_GRAD
	slideGradient(titleGrad, 2.4)

	local sub = Instance.new("TextLabel", Card)
	sub.Text = "Tudo que estiver ligado no painel será desligado."
	sub.Font = Enum.Font.Gotham
	sub.TextSize = 12
	sub.TextColor3 = C.muted
	sub.BackgroundTransparency = 1
	sub.TextWrapped = true
	sub.TextXAlignment = Enum.TextXAlignment.Left
	sub.Size = UDim2.new(1, -32, 0, 34)
	sub.Position = UDim2.new(0, 16, 0, 50)
	sub.ZIndex = 72

	local cancel = Instance.new("TextButton", Card)
	cancel.Text = "Cancelar"
	cancel.Font = Enum.Font.GothamBold
	cancel.TextSize = 13
	cancel.TextColor3 = C.text
	cancel.BackgroundColor3 = C.card
	cancel.AutoButtonColor = false
	cancel.BorderSizePixel = 0
	cancel.Size = UDim2.new(0, 140, 0, 38)
	cancel.Position = UDim2.new(0, 16, 1, -52)
	corner(cancel, 10)
	stroke(cancel, C.stroke, 1, 0.4)
	cancel.ZIndex = 72

	local okBtn = Instance.new("TextButton", Card)
	okBtn.Text = ""
	okBtn.AutoButtonColor = false
	okBtn.BackgroundColor3 = C.card
	okBtn.BackgroundTransparency = 0.05
	okBtn.BorderSizePixel = 0
	okBtn.Size = UDim2.new(0, 150, 0, 38)
	okBtn.Position = UDim2.new(1, -166, 1, -52)
	corner(okBtn, 10)
	okBtn.ZIndex = 72
	local okStroke = stroke(okBtn, C.stroke, 1, 0.4)
	local okGrad = Instance.new("UIGradient", okBtn)
	okGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 110, 170)),
	})
	okGrad.Enabled = false

	-- texto em label proprio: o UIGradient do botao tinge o texto do TextButton e o deixava invisivel
	local okLabel = Instance.new("TextLabel", okBtn)
	okLabel.Name = "Label"
	okLabel.Text = "Confirmar (5)"
	okLabel.Font = Enum.Font.GothamBold
	okLabel.TextSize = 13
	okLabel.TextColor3 = C.muted
	okLabel.BackgroundTransparency = 1
	okLabel.Size = UDim2.new(1, 0, 1, 0)
	okLabel.ZIndex = 73

	local confirmFn = nil
	local gen = 0
	local confirmReady = false

	showConfirm = function(onConfirm)
		confirmFn = onConfirm
		gen = gen + 1
		local myGen = gen
		confirmReady = false
		okLabel.Text = "Confirmar (5)"
		okBtn.BackgroundColor3 = C.card
		okBtn.BackgroundTransparency = 0.05
		okLabel.TextColor3 = C.muted
		okStroke.Transparency = 0.4
		okGrad.Enabled = false
		Mask.Visible = true
		task.spawn(function()
			for i = 4, 1, -1 do
				task.wait(1)
				if gen ~= myGen or not Mask.Visible then return end
				okLabel.Text = "Confirmar (" .. i .. ")"
			end
			task.wait(1)
			if gen ~= myGen or not Mask.Visible then return end
			confirmReady = true
			okLabel.Text = "Confirmar"
			okBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			okBtn.BackgroundTransparency = 0
			okLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			okStroke.Transparency = 1
			okGrad.Enabled = true
		end)
	end

	cancel.MouseButton1Click:Connect(function()
		gen = gen + 1
		confirmReady = false
		Mask.Visible = false
	end)

	okBtn.MouseButton1Click:Connect(function()
		if not confirmReady then return end
		confirmReady = false
		Mask.Visible = false
		local fn = confirmFn
		confirmFn = nil
		if fn then pcall(fn) end
	end)
end

--// COMPONENTES
local function createKeybindBox(parent, yOffset)
	local keyBox = Instance.new("TextBox", parent)
	keyBox.Name = "KeyBox"
	keyBox.Size = UDim2.new(0, 28, 0, 22)
	if yOffset then
		keyBox.Position = UDim2.new(1, -96, 0, yOffset)
	else
		keyBox.Position = UDim2.new(1, -96, 0.5, -11)
	end
	keyBox.BackgroundColor3 = Color3.fromRGB(18, 13, 14)
	keyBox.TextColor3 = C.text
	keyBox.Font = Enum.Font.GothamBold
	keyBox.TextSize = 11
	keyBox.Text = ""
	keyBox.PlaceholderText = "key"
	keyBox.Visible = false
	corner(keyBox, 6)
	table.insert(allKeybindBoxes, keyBox)

	keyBox:GetPropertyChangedSignal("Text"):Connect(function()
		local trimmed = keyBox.Text:sub(1, 1):upper()
		if keyBox.Text ~= trimmed then
			keyBox.Text = trimmed
		end
	end)

	return keyBox
end

-- switch no estilo da referencia: desligado preto com borda rosa, ligado vermelho -> rosa, com flor
local function createSwitch(parent, position, clickable, gold)
	local holder
	if clickable then
		holder = Instance.new("TextButton", parent)
		holder.Text = ""
		holder.AutoButtonColor = false
	else
		holder = Instance.new("Frame", parent)
	end
	holder.Name = "Switch"
	holder.Size = UDim2.new(0, 48, 0, 24)
	holder.Position = position
	holder.BackgroundTransparency = 1
	holder.BorderSizePixel = 0

	local glow = Instance.new("Frame", holder)
	glow.Name = "Glow"
	glow.Size = UDim2.new(0, 58, 0, 34)
	glow.Position = UDim2.new(0.5, -29, 0.5, -17)
	glow.BackgroundColor3 = gold and C.gold or Color3.fromRGB(255, 51, 85)
	glow.BackgroundTransparency = 0.84
	glow.BorderSizePixel = 0
	corner(glow, 17)

	local track = Instance.new("Frame", holder)
	track.Name = "Track"
	track.Size = UDim2.new(1, 0, 1, 0)
	track.BackgroundColor3 = Color3.fromRGB(24, 17, 19)
	track.BorderSizePixel = 0
	corner(track, 12)
	local trackStroke = stroke(track, gold and C.goldSoft or Color3.fromRGB(255, 70, 100), 1.25, 0.15)

	local fill = Instance.new("Frame", track)
	fill.Name = "Fill"
	fill.Size = UDim2.new(1, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	fill.BackgroundTransparency = 1
	fill.BorderSizePixel = 0
	corner(fill, 12)
	local fillGrad = Instance.new("UIGradient", fill)
	fillGrad.Color = gold and C.switchGradGold or ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 51, 85)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 96, 128)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 176)),
	})

	local flower = icon(track, "flower", 12, gold and C.goldSoft or Color3.fromRGB(255, 150, 195))
	flower.Name = "Flower"
	flower.Position = UDim2.new(0, 29, 0.5, -6)

	local knob = Instance.new("Frame", track)
	knob.Name = "Knob"
	knob.Size = UDim2.new(0, 20, 0, 20)
	knob.Position = UDim2.new(0, 2, 0.5, -10)
	knob.BackgroundColor3 = Color3.fromRGB(236, 224, 228)
	knob.BorderSizePixel = 0
	corner(knob, 10)
	stroke(knob, gold and C.goldSoft or Color3.fromRGB(255, 96, 140), 1, 0.3)

	local function setVisual(on)
		tween(fill, 0.18, { BackgroundTransparency = on and 0 or 1 })
		tween(trackStroke, 0.18, { Transparency = on and 0.02 or 0.14 })
		tween(glow, 0.18, { BackgroundTransparency = on and 0.68 or 0.84 })
		tween(knob, 0.18, {
			Position = on and UDim2.new(0, 26, 0.5, -10) or UDim2.new(0, 2, 0.5, -10),
			BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(236, 224, 228),
		})
		tween(flower, 0.18, {
			Position = on and UDim2.new(0, 7, 0.5, -6) or UDim2.new(0, 29, 0.5, -6),
		})
	end

	return { frame = holder, setVisual = setVisual }
end

local function createToggle(text, parent, callback, opts)
	opts = opts or {}
	local isOneTime = opts.isOneTime == true
	local isSub = opts.sub == true
	local gold = C.isGoldParent(parent)

	local row = Instance.new("TextButton", parent)
	row.Name = isSub and "SubToggleRow" or "ToggleRow"
	row.Size = UDim2.new(1, -4, 0, isSub and 32 or 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = isSub and 0.12 or 0.05
	row.AutoButtonColor = false
	row.Text = ""
	row.ClipsDescendants = false
	corner(row, isSub and 12 or 14)
	local rowStroke = stroke(row, gold and C.goldDark or C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Rotation = 0
	rowGrad.Color = gold and C.cardGradGold or CARD_GRAD

	local scale = Instance.new("UIScale", row)
	scale.Scale = 1

	local iconSize = isSub and 16 or 20
	local cardIcon = icon(row, opts.icon or "play", iconSize, gold and Color3.fromRGB(255, 255, 255) or C.accent)
	if gold then
		-- icone com cor prismatica (o gradiente tinge a imagem)
		local iconGrad = Instance.new("UIGradient", cardIcon)
		iconGrad.Color = C.prismaGrad
		slideGradient(iconGrad, 3.6)
	end
	cardIcon.Position = UDim2.new(0, isSub and 34 or 16, 0.5, -iconSize / 2)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = isSub and 13 or 15
	label.TextColor3 = isSub and C.muted or C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, isSub and -150 or -170, 1, 0)
	label.Position = UDim2.new(0, isSub and 60 or 48, 0, 0)

	if gold then
		label.TextColor3 = Color3.fromRGB(255, 255, 255)
		local labelGrad = Instance.new("UIGradient", label)
		labelGrad.Color = C.prismaGrad
		slideGradient(labelGrad, 3.2)
	end

	local playShine = textShine(label, row, gold and C.goldSoft or nil, gold == true)
	local pulseOn, pulseOff = textPulse(label, gold and C.goldSoft or nil)
	if gold then
		-- nome prismatico: o pulso de cor mudaria a paleta do gradiente
		pulseOn = function() end
		pulseOff = function() end
	end

	local keyBox = createKeybindBox(row)

	local sw = createSwitch(row, isSub and UDim2.new(1, -58, 0.5, -12) or UDim2.new(1, -60, 0.5, -12), true, gold)

	local toggled = false

	local function setVisual(on)
		sw.setVisual(on)
		tween(rowStroke, 0.18, { Color = on and (gold and C.gold or C.accent) or (gold and C.goldDark or C.stroke), Transparency = on and 0.25 or 0.45 })
		if not isOneTime then
			if on then pulseOn() else pulseOff() end
		end
	end

	local function toggleAction()
		if toggled and isOneTime then return end
		local previous = toggled
		toggled = not toggled
		setVisual(toggled)
		if isOneTime and toggled then
			-- tira o "[ERRO]" de uma tentativa anterior
			label.Text = text
			label.TextColor3 = isSub and C.muted or C.text
		end

		if callback then
			local ok, err = pcall(callback, toggled)
			if not ok then
				warn("[CRK] Erro no toggle '" .. text .. "': " .. tostring(err))
				toggled = previous
				setVisual(toggled)
				if isOneTime then
					label.Text = text .. " [ERRO]"
					label.TextColor3 = C.accent
				end
				return
			end
		end

		if isOneTime and toggled then
			label.Text = text .. " [LOADED]"
			label.TextColor3 = C.green
		end
	end

	-- o interruptor liga/desliga; tocar no card mostra a legenda (quando o card tem uma)
	sw.frame.MouseButton1Click:Connect(toggleAction)
	descOnTap(row, opts.desc)
	keybindActions[keyBox] = toggleAction

	row.MouseEnter:Connect(function()
		rowGrad.Color = gold and C.cardGradGoldHover or CARD_GRAD_HOVER
		playShine()
	end)
	row.MouseLeave:Connect(function()
		rowGrad.Color = gold and C.cardGradGold or CARD_GRAD
		tween(scale, 0.1, { Scale = 1 })
	end)
	row.MouseButton1Down:Connect(function()
		tween(scale, 0.07, { Scale = 0.975 })
	end)
	row.MouseButton1Up:Connect(function()
		tween(scale, 0.12, { Scale = 1 })
	end)

	local function setState(on, runCallback)
		if toggled == on then return end
		toggled = on
		setVisual(toggled)
		if runCallback ~= false and callback then
			pcall(callback, toggled)
		end
	end

	-- toggles do painel (fora da aba Dev e fora dos "uma vez so") entram no "Resetar tudo"
	if not isOneTime and not gold then
		C.toggleResets[#C.toggleResets + 1] = function()
			if toggled then setState(false, true) end
		end
	end

	return function() return toggled end, row, setState
end

-- slider: arrasta ou clica na barra
local activeSlider = nil
local function releaseSlider()
	if activeSlider and activeSlider.scroll then
		pcall(function() activeSlider.scroll.ScrollingEnabled = true end)
	end
	activeSlider = nil
end
track(UIS.InputChanged:Connect(function(input)
	local s = activeSlider
	if not s then return end
	local sameTouch = s.input == input
	local mouseDrag = s.input.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
	if sameTouch or mouseDrag then
		local pos = input.Position
		if pos and s.frame.AbsolutePosition and s.frame.AbsoluteSize then
			local rel = (pos.X - s.frame.AbsolutePosition.X) / math.max(1, s.frame.AbsoluteSize.X)
			s.apply(s.min + (s.max - s.min) * math.clamp(rel, 0, 1), true)
		end
	end
end))
track(UIS.InputEnded:Connect(function(input)
	local s = activeSlider
	if s and input == s.input then releaseSlider() end
end))

local function createSliderToggle(text, parent, min, max, default, opts)
	opts = opts or {}

	local row = Instance.new("Frame", parent)
	row.Name = "SliderToggleRow"
	row.Size = UDim2.new(1, -4, 0, 86)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = 0.05
	row.BorderSizePixel = 0
	corner(row, 14)
	local rowStroke = stroke(row, C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Rotation = 0
	rowGrad.Color = CARD_GRAD

	local cardIcon = icon(row, opts.icon or "play", 20, C.accent)
	cardIcon.Position = UDim2.new(0, 16, 0, 14)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = 15
	label.TextColor3 = C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -130, 0, 22)
	label.Position = UDim2.new(0, 48, 0, 10)

	local playShine = textShine(label, row)
	local pulseOn, pulseOff = textPulse(label)

	local sw = createSwitch(row, UDim2.new(1, -60, 0, 14), true)
	local switch = sw.frame

	local keyBox = createKeybindBox(row, 15)

	local trackFrame = Instance.new("Frame", row)
	trackFrame.Name = "SliderTrack"
	trackFrame.Active = true
	trackFrame.Size = UDim2.new(1, -154, 0, 8)
	trackFrame.Position = UDim2.new(0, 48, 0, 56)
	trackFrame.BackgroundColor3 = C.track
	trackFrame.BorderSizePixel = 0
	corner(trackFrame, 4)

	local fill = Instance.new("Frame", trackFrame)
	fill.Name = "Fill"
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = C.accent
	fill.BorderSizePixel = 0
	corner(fill, 4)

	local knob = Instance.new("Frame", trackFrame)
	knob.Name = "Knob"
	knob.Size = UDim2.new(0, 16, 0, 16)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	corner(knob, 8)

	-- stepper: − valor +
	local stepper = Instance.new("Frame", row)
	stepper.Name = "Stepper"
	stepper.Size = UDim2.new(0, 88, 0, 28)
	stepper.Position = UDim2.new(1, -100, 0, 46)
	stepper.BackgroundColor3 = Color3.fromRGB(16, 12, 13)
	stepper.BorderSizePixel = 0
	corner(stepper, 9)
	stroke(stepper, C.stroke, 1, 0.55)

	local minus = Instance.new("TextButton", stepper)
	minus.Name = "Minus"
	minus.Text = "−"
	minus.Font = Enum.Font.GothamBold
	minus.TextSize = 17
	minus.TextColor3 = C.text
	minus.BackgroundTransparency = 1
	minus.AutoButtonColor = false
	minus.Size = UDim2.new(0, 26, 1, 0)
	minus.Position = UDim2.new(0, 0, 0, 0)

	local valueLabel = Instance.new("TextBox", stepper)
	valueLabel.Name = "Value"
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.TextSize = 13
	valueLabel.TextColor3 = C.text
	valueLabel.BackgroundTransparency = 1
	valueLabel.BorderSizePixel = 0
	valueLabel.TextXAlignment = Enum.TextXAlignment.Center
	valueLabel.ClearTextOnFocus = true
	valueLabel.Size = UDim2.new(0, 32, 1, 0)
	valueLabel.Position = UDim2.new(0, 28, 0, 0)

	local plus = Instance.new("TextButton", stepper)
	plus.Name = "Plus"
	plus.Text = "+"
	plus.Font = Enum.Font.GothamBold
	plus.TextSize = 17
	plus.TextColor3 = C.text
	plus.BackgroundTransparency = 1
	plus.AutoButtonColor = false
	plus.Size = UDim2.new(0, 26, 1, 0)
	plus.Position = UDim2.new(0, 62, 0, 0)

	local toggled = false
	local value = default

	local function applyValue(v, fire)
		if type(v) ~= "number" or v ~= v then v = value end -- recusa "nan"
		v = math.floor(math.clamp(v, min, max) + 0.5)
		value = v
		local alpha = (v - min) / (max - min)
		fill.Size = UDim2.new(alpha, 0, 1, 0)
		knob.Position = UDim2.new(alpha, -8, 0.5, -8)
		valueLabel.Text = tostring(v)
		if fire and opts.onValue then pcall(opts.onValue, v, toggled) end
	end
	applyValue(default, false)

	valueLabel.FocusLost:Connect(function()
		applyValue(tonumber(valueLabel.Text) or value, true)
	end)
	minus.MouseButton1Click:Connect(function()
		applyValue(value - 1, true)
	end)
	plus.MouseButton1Click:Connect(function()
		applyValue(value + 1, true)
	end)

	local function setSwitchVisual(on)
		sw.setVisual(on)
		tween(rowStroke, 0.18, { Color = on and C.accent or C.stroke, Transparency = on and 0.25 or 0.45 })
		if on then pulseOn() else pulseOff() end
	end

	local function toggleAction()
		toggled = not toggled
		setSwitchVisual(toggled)
		if opts.onToggle then
			local ok, err = pcall(opts.onToggle, toggled)
			if not ok then
				warn("[CRK] Erro no toggle '" .. text .. "': " .. tostring(err))
				toggled = not toggled
				setSwitchVisual(toggled)
				return
			end
		end
		if toggled and opts.onValue then
			pcall(opts.onValue, value, toggled)
		end
	end

	switch.MouseButton1Click:Connect(toggleAction)
	keybindActions[keyBox] = toggleAction
	if not C.isGoldParent(parent) then
		C.toggleResets[#C.toggleResets + 1] = function()
			if toggled then toggleAction() end
		end
	end
	row.MouseEnter:Connect(function()
		rowGrad.Color = CARD_GRAD_HOVER
		playShine()
	end)
	row.MouseLeave:Connect(function()
		rowGrad.Color = CARD_GRAD
	end)
	descOnTap(row, opts.desc)

	trackFrame.InputBegan:Connect(function(input)
		if activeSlider then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local scroll = nil
			pcall(function() scroll = row:FindFirstAncestorOfClass("ScrollingFrame") end)
			if scroll then pcall(function() scroll.ScrollingEnabled = false end) end
			activeSlider = { input = input, frame = trackFrame, apply = applyValue, min = min, max = max, scroll = scroll }
			local pos = input.Position
			if pos and trackFrame.AbsolutePosition and trackFrame.AbsoluteSize then
				local rel = (pos.X - trackFrame.AbsolutePosition.X) / math.max(1, trackFrame.AbsoluteSize.X)
				applyValue(min + (max - min) * math.clamp(rel, 0, 1), true)
			end
		end
	end)

	return {
		enabled = function() return toggled end,
		value = function() return value end,
		row = row,
	}
end

local function createActionButton(text, parent, callback, danger, iconKey, desc, holdLegend)
	local gold = C.isGoldParent(parent)
	local row = Instance.new("TextButton", parent)
	row.Name = "ActionRow"
	row.Size = UDim2.new(1, -4, 0, 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = 0.05
	row.AutoButtonColor = false
	row.Text = ""
	row.ClipsDescendants = false
	corner(row, 14)
	stroke(row, danger and C.accent or (gold and C.goldDark or C.stroke), 1, 0.5)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Rotation = 0
	rowGrad.Color = gold and C.cardGradGold or CARD_GRAD

	local scale = Instance.new("UIScale", row)
	scale.Scale = 1

	local cardIcon = icon(row, iconKey or (danger and "power" or "play"), 20, (danger and C.accent) or (gold and Color3.fromRGB(255, 255, 255) or C.accent))
	if gold and not danger then
		local iconGrad = Instance.new("UIGradient", cardIcon)
		iconGrad.Color = C.prismaGrad
		slideGradient(iconGrad, 3.6)
	end
	cardIcon.Position = UDim2.new(0, 16, 0.5, -10)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = 15
	label.TextColor3 = danger and Color3.fromRGB(255, 190, 195) or C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -70, 1, 0)
	label.Position = UDim2.new(0, 48, 0, 0)

	if gold then
		label.TextColor3 = Color3.fromRGB(255, 255, 255)
		local labelGrad = Instance.new("UIGradient", label)
		labelGrad.Color = C.prismaGrad
		slideGradient(labelGrad, 3.0)
	end

	local playShine = textShine(label, row, gold and C.goldSoft or nil, gold == true)

	local skipClick = false
	row.MouseButton1Click:Connect(function()
		if skipClick then
			skipClick = false
			return
		end
		if callback then
			local ok, err = pcall(callback)
			if not ok then warn("[CRK] Erro em '" .. text .. "': " .. tostring(err)) end
		end
	end)
	row.MouseButton1Down:Connect(function() tween(scale, 0.07, { Scale = 0.975 }) end)
	row.MouseButton1Up:Connect(function() tween(scale, 0.12, { Scale = 1 }) end)
	row.MouseEnter:Connect(function()
		rowGrad.Color = gold and C.cardGradGoldHover or CARD_GRAD_HOVER
		playShine()
	end)
	row.MouseLeave:Connect(function() rowGrad.Color = gold and C.cardGradGold or CARD_GRAD end)

	if holdLegend then
		-- segurar (0,4 s) abre/fecha a legenda; tocar continua executando a acao
		local toggleDesc = descHold(row, desc)
		local holdSeq = 0
		local function cancelHold() holdSeq = holdSeq + 1 end
		row.MouseButton1Down:Connect(function()
			skipClick = false
			holdSeq = holdSeq + 1
			local mine = holdSeq
			task.delay(0.4, function()
				if row.Parent == nil or holdSeq ~= mine then return end
				skipClick = true
				toggleDesc()
			end)
		end)
		row.MouseButton1Up:Connect(cancelHold)
		row.MouseLeave:Connect(cancelHold)
	else
		descOnHover(row, desc)
	end

	return row
end

local function createSectionLabel(text, parent, iconKey)
	local gold = C.isGoldParent(parent)
	local wrap = Instance.new("Frame", parent)
	wrap.Name = "SectionLabel"
	wrap.Size = UDim2.new(1, -4, 0, 22)
	wrap.BackgroundTransparency = 1

	local ic = icon(wrap, iconKey or "zap", 14, gold and C.gold or C.accent)
	ic.Position = UDim2.new(0, 2, 0, 4)

	local lbl = Instance.new("TextLabel", wrap)
	lbl.Name = "Text"
	lbl.Text = text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 12
	lbl.TextColor3 = C.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextYAlignment = Enum.TextYAlignment.Center
	lbl.BackgroundTransparency = 1
	lbl.AutomaticSize = Enum.AutomaticSize.X
	lbl.Size = UDim2.new(0, 0, 1, 0)
	lbl.Position = UDim2.new(0, 24, 0, 0)

	local line = Instance.new("Frame", wrap)
	line.Name = "Line"
	line.BackgroundColor3 = gold and C.gold or C.accent
	line.BorderSizePixel = 0
	local grad = Instance.new("UIGradient", line)
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.1),
		NumberSequenceKeypoint.new(1, 1),
	})
	local function layoutLine()
		local startX = 24 + lbl.AbsoluteSize.X + 10
		line.Position = UDim2.new(0, startX, 0.5, -1)
		line.Size = UDim2.new(1, -startX, 0, 2)
	end
	lbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutLine)
	task.defer(layoutLine)

	return wrap
end

