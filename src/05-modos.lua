--// ABAS (sidebar vertical)
local tabs = {}
local currentTab = nil
local switchTab

-- gradientes da aba ativa: vermelho (tema normal) e dourado (tema da aba Dev)
local TAB_GRAD_RED = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(247, 0, 25)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(111, 1, 16)),
})
local TAB_GRAD_GOLD = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(176, 120, 20)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(94, 62, 10)),
})

local function createTab(id, label, subtitle, index, iconKey)
	local btn = Instance.new("TextButton", NavHolder)
	btn.Name = "Nav_" .. id
	btn.LayoutOrder = index
	btn.Size = UDim2.new(1, 0, 0, 40)
	btn.BackgroundColor3 = C.accent
	btn.BackgroundTransparency = 1
	btn.AutoButtonColor = false
	btn.Text = ""
	corner(btn, 12)

	local grad = Instance.new("UIGradient", btn)
	grad.Color = TAB_GRAD_RED
	grad.Rotation = 0

	local btnStroke = Instance.new("UIStroke", btn)
	btnStroke.Color = Color3.fromRGB(255, 130, 140)
	btnStroke.Thickness = 1
	btnStroke.Transparency = 1
	btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	local scale = Instance.new("UIScale", btn)
	scale.Scale = 1

	local ic = icon(btn, iconKey or "play", 18, C.muted)
	ic.Position = UDim2.new(0, 12, 0.5, -9)

	local lbl = Instance.new("TextLabel", btn)
	lbl.Name = "Label"
	lbl.Text = label
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.TextColor3 = C.muted
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -50, 1, 0)
	lbl.Position = UDim2.new(0, 40, 0, 0)

	local cont = Instance.new("ScrollingFrame", Content)
	cont.Name = "Container_" .. id
	cont.Size = UDim2.new(1, 0, 1, -68)
	cont.Position = UDim2.new(0, 0, 0, 68)
	cont.BackgroundTransparency = 1
	cont.BorderSizePixel = 0
	cont.ScrollBarThickness = 2
	cont.ScrollBarImageColor3 = C.accent
	cont.Visible = false
	pcall(function() cont.AutomaticCanvasSize = Enum.AutomaticSize.Y end)
	local layout = Instance.new("UIListLayout", cont)
	layout.Padding = UDim.new(0, 8)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	local pad = Instance.new("UIPadding", cont)
	pad.PaddingLeft = UDim.new(0, 16)
	pad.PaddingRight = UDim.new(0, 16)
	pad.PaddingTop = UDim.new(0, 6)
	pad.PaddingBottom = UDim.new(0, 10)

	btn.MouseButton1Click:Connect(function()
		switchTab(id)
	end)
	btn.MouseEnter:Connect(function()
		if currentTab ~= id then
			tween(btn, 0.12, { BackgroundTransparency = 0.82 })
			tween(lbl, 0.12, { TextColor3 = C.text })
			tween(ic, 0.12, { ImageColor3 = C.text })
		end
	end)
	btn.MouseLeave:Connect(function()
		if currentTab ~= id then
			tween(btn, 0.12, { BackgroundTransparency = 1 })
			tween(lbl, 0.12, { TextColor3 = C.muted })
			tween(ic, 0.12, { ImageColor3 = C.muted })
		end
	end)
	btn.MouseButton1Down:Connect(function() tween(scale, 0.07, { Scale = 0.97 }) end)
	btn.MouseButton1Up:Connect(function() tween(scale, 0.12, { Scale = 1 }) end)

	tabs[id] = {
		button = btn,
		container = cont,
		label = lbl,
		icon = ic,
		stroke = btnStroke,
		gradient = grad,
		labelText = label,
		subtitle = subtitle,
		iconKey = iconKey,
	}
	return cont
end

switchTab = function(id)
	if not tabs[id] then return end
	if currentTab == id then return end -- tocar na aba ja aberta nao reinicia a cascata
	currentTab = id
	for k, t in pairs(tabs) do
		t.container.Visible = (k == id)
		if k == id then
			t.container.Position = UDim2.new(0, 0, 0, 76)
			tween(t.container, 0.18, { Position = UDim2.new(0, 0, 0, 68) })
			tween(t.button, 0.16, { BackgroundTransparency = 0 })
			tween(t.label, 0.16, { TextColor3 = Color3.fromRGB(255, 255, 255) })
			tween(t.icon, 0.16, { ImageColor3 = Color3.fromRGB(255, 255, 255) })
			tween(t.stroke, 0.16, { Transparency = 0.2 })
		else
			tween(t.button, 0.16, { BackgroundTransparency = 1 })
			tween(t.label, 0.16, { TextColor3 = C.muted })
			tween(t.icon, 0.16, { ImageColor3 = C.muted })
			tween(t.stroke, 0.16, { Transparency = 1 })
		end
	end
	-- tema dourado enquanto a aba Dev esta aberta (volta ao vermelho nas outras)
	local gold = (id == "dev")
	for k, t in pairs(tabs) do
		t.gradient.Color = (k == id and gold) and TAB_GRAD_GOLD or TAB_GRAD_RED
		t.stroke.Color = (k == id and gold) and Color3.fromRGB(255, 214, 130) or Color3.fromRGB(255, 130, 140)
	end
	pageGrad.Color = gold and C.prismaGrad or SLIDE_GRAD
	PageTitle.Text = tabs[id].labelText
	PageSub.Text = tabs[id].subtitle or ""
	if gold then
		-- aba Dev: icone da coroa e titulo em cor prismatica
		applyIcon(PageIcon, tabs[id].iconKey or "zap", Color3.fromRGB(255, 255, 255))
		if C.pageIconGrad then C.pageIconGrad.Enabled = true end
	else
		applyIcon(PageIcon, tabs[id].iconKey or "zap", C.accent)
		if C.pageIconGrad then C.pageIconGrad.Enabled = false end
	end
	-- titulo desliza para dentro e os cards entram em cascata (so visual)
	PageTitle.TextTransparency = 1
	PageTitle.Position = UDim2.new(0, 42, 0, 8)
	tween(PageTitle, 0.22, { TextTransparency = 0, Position = UDim2.new(0, 52, 0, 8) })
	PageSub.TextTransparency = 1
	tween(PageSub, 0.25, { TextTransparency = 0 })
	cascadeTexts(tabs[id].container)
end
--// LÓGICA ANTI LAG ULTRA (reversível: guarda tudo e restaura ao desligar)
local antiLag = {
	active = false,
	gen = 0,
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

		-- varredura em lotes (400 por passo): nao trava o quadro em mapa cheio
		antiLag.gen = antiLag.gen + 1
		local gen = antiLag.gen
		task.spawn(function()
			local list = Workspace:GetDescendants()
			local i = 1
			while i <= #list do
				if not antiLag.active or antiLag.gen ~= gen then return end
				local last = math.min(i + 399, #list)
				for k = i, last do
					local v = list[k]
					if v.Parent ~= nil then
						if v:IsA("BasePart") then
							if antiLag.parts[v] == nil then
								antiLag.parts[v] = { v.Material, v.Reflectance }
							end
							v.Material = Enum.Material.SmoothPlastic
							v.Reflectance = 0
						elseif v:IsA("Decal") or v:IsA("Texture") then
							if antiLag.decals[v] == nil then
								antiLag.decals[v] = v.Transparency
							end
							v.Transparency = 1
						end
					end
				end
				i = last + 1
				if i <= #list then task.wait() end
			end
		end)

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
		antiLag.gen = antiLag.gen + 1 -- cancela a varredura em lotes que ainda estiver rodando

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
local xrayGen = 0

local function applyXRayToPart(part)
	if part.Transparency >= 1 then return end
	if xrayOriginals[part] == nil then
		xrayOriginals[part] = part.LocalTransparencyModifier
	end
	part.LocalTransparencyModifier = 0.7
end

local function setXRay(state)
	xrayGen = xrayGen + 1
	local gen = xrayGen
	if state then
		xrayConn = Workspace.DescendantAdded:Connect(function(v)
			if v:IsA("BasePart") then
				local char2 = LocalPlayer.Character
				if char2 and v:IsDescendantOf(char2) then return end
				pcall(applyXRayToPart, v)
			end
		end)
		-- varredura em lotes (400 por passo): nao trava o quadro em mapa cheio
		task.spawn(function()
			local list = Workspace:GetDescendants()
			local i = 1
			while i <= #list do
				if xrayGen ~= gen then return end
				local char = LocalPlayer.Character
				local last = math.min(i + 399, #list)
				for k = i, last do
					local v = list[k]
					if v.Parent ~= nil and v:IsA("BasePart") and (not char or not v:IsDescendantOf(char)) then
						pcall(applyXRayToPart, v)
					end
				end
				i = last + 1
				if i <= #list then task.wait() end
			end
		end)
	else
		if xrayConn then
			xrayConn:Disconnect()
			xrayConn = nil
		end
		for part, old in pairs(xrayOriginals) do
			if part and part.Parent then
				pcall(function() part.LocalTransparencyModifier = old end)
			end
		end
		table.clear(xrayOriginals)
	end
end

-- poda: anti-lag e X-Ray guardam pecas ate desligar; de 5 em 5 s tira das tabelas o que ja foi destruido
track(RunService.Heartbeat:Connect(function(dt)
	miscTimers.pruneAt = miscTimers.pruneAt + dt
	if miscTimers.pruneAt < 5 then return end
	miscTimers.pruneAt = 0
	for part in pairs(antiLag.parts) do
		if not part.Parent then antiLag.parts[part] = nil end
	end
	for decal in pairs(antiLag.decals) do
		if not decal.Parent then antiLag.decals[decal] = nil end
	end
	for part in pairs(xrayOriginals) do
		if not part.Parent then xrayOriginals[part] = nil end
	end
end))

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
		if not ok then warn("[CRK] Erro ao parar Reveal Anomaly: " .. tostring(err)) end
	end
end

local function startRevealAnomal(onFail)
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
			-- tempo limite curto em cada espera: em jogo sem os objetos do modo, desiste em vez de esperar para sempre
			local state = game:GetService("ReplicatedStorage"):WaitForChild("GameState", 2)
			local agents = workspace:WaitForChild("DeerAgents", 1)
			local visuals = workspace:WaitForChild("DeerVisuals", 1)
			if session.stopped then return end
			if not (state and agents and visuals) then
				error("este jogo não tem os objetos do modo (GameState / DeerAgents / DeerVisuals)")
			end
			local run = game:GetService("RunService")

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
			warn("[CRK] Erro no Reveal Anomaly: " .. tostring(err))
			stopRevealAnomal()
			if onFail then pcall(onFail, tostring(err)) end
		elseif not session.stopped then
			notify("Reveal Anomaly", "Ativado: destacando Deers anômalos", C.green)
		end
	end)
end

--// DEFAULTS DO JOGO
-- Os valores originais sao lidos na hora em que a funcao e ligada (nunca na carga do script,
-- para o login nao ficar esperando o personagem nascer).
local speedJump = { speedActive = false, jumpActive = false, speedCaptured = false, jumpCaptured = false }

local function getHum()
	local char = LocalPlayer.Character
	if not char then return nil, nil end
	return char:FindFirstChildOfClass("Humanoid"), char
end

local function captureSpeedDefault()
	local hum = getHum()
	if hum then
		gameDefaultSpeed = hum.WalkSpeed
		speedJump.speedCaptured = true
	end
end

local function captureJumpDefault()
	local hum = getHum()
	if hum then
		if hum.UseJumpPower then
			gameDefaultJump = hum.JumpPower
		else
			gameDefaultJump = hum.JumpHeight
		end
		speedJump.jumpCaptured = true
	end
end

local function restoreSpeed()
	if not (speedJump.speedActive and speedJump.speedCaptured) then return end
	local hum = getHum()
	if hum then hum.WalkSpeed = gameDefaultSpeed end
end

local function restoreJump()
	if not (speedJump.jumpActive and speedJump.jumpCaptured) then return end
	local hum = getHum()
	if hum then
		if hum.UseJumpPower then
			hum.JumpPower = gameDefaultJump
		else
			hum.JumpHeight = gameDefaultJump
		end
	end
end

-- mantem os valores originais frescos quando o personagem nasce
track(LocalPlayer.CharacterAdded:Connect(function()
	task.delay(0.5, function()
		if not speedJump.speedActive then captureSpeedDefault() end
		if not speedJump.jumpActive then captureJumpDefault() end
	end)
end))

-- o slider trabalha em "JumpPower"; se o jogo usa JumpHeight, converte (h = v² / (2g))
local function applyJumpValue(v)
	local hum = getHum()
	if not hum then return end
	if hum.UseJumpPower then
		hum.JumpPower = v
	else
		local g = Workspace.Gravity
		if not g or g <= 0 then g = 196.2 end
		hum.JumpHeight = (v * v) / (2 * g)
	end
end

--// HUD DE FPS
local FpsHUD = Instance.new("Frame", ScreenGui)
FpsHUD.Name = "FpsHUD"
FpsHUD.Size = UDim2.new(0, 210, 0, 34)
FpsHUD.Position = UDim2.new(0, 16, 1, -50)
FpsHUD.BackgroundColor3 = C.card
FpsHUD.BackgroundTransparency = 0.1
FpsHUD.BorderSizePixel = 0
FpsHUD.Visible = false
corner(FpsHUD, 10)
stroke(FpsHUD, C.stroke, 1, 0.55)

local FPSLabel = Instance.new("TextLabel", FpsHUD)
FPSLabel.Size = UDim2.new(1, 0, 1, 0)
FPSLabel.BackgroundTransparency = 1
FPSLabel.TextColor3 = C.text
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextSize = 14
FPSLabel.Text = "FPS: 0"

local lastTime = tick()
local framesCount = 0
track(RunService.RenderStepped:Connect(function()
	framesCount = framesCount + 1
	local now = tick()
	if now - lastTime >= 1 then
		local ping = 0
		local okP, p = pcall(function()
			return stats().Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		if okP and type(p) == "number" then
			ping = math.floor(p + 0.5)
		end
		-- placar ao vivo no cartao da sidebar (sempre ligado)
		if StatusOnline then
			StatusOnline.Text = "FPS " .. framesCount .. "  ·  " .. ping .. " ms"
		end
		if FpsHUD.Visible then
			FPSLabel.Text = "FPS: " .. framesCount .. "   ·   Ping: " .. ping .. " ms"
		end
		framesCount = 0
		lastTime = now
	end
end))

